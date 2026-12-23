package proletarius.vowifi

import android.os.Handler
import android.os.Looper
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import mobilecore.Engine
import mobilecore.Host

/** Sends a request to Dart from the main thread; the reply comes back through the callback. */
internal typealias DartRequest = (json: String, reply: (Result<Any?>) -> Unit) -> Unit

/**
 * One engine and its host. A new pair is made for every session, so callbacks
 * of an old reader generation cannot reach a replacement session.
 */
internal class VowifiSession(
    val generation: Long,
    val cardOnly: Boolean,
    private val exchange: DartRequest,
    private val store: DartRequest,
    private val event: (String) -> Unit,
) : Host {
    private class Pending {
        private val done = CountDownLatch(1)
        private var outcome: Result<Any?>? = null

        @Synchronized
        fun complete(result: Result<Any?>) {
            if (outcome != null) return
            outcome = result
            done.countDown()
        }

        fun await(seconds: Long, timeoutMessage: String): Any? {
            if (!done.await(seconds, TimeUnit.SECONDS)) complete(Result.failure(Exception(timeoutMessage)))
            return synchronized(this) { outcome!! }.getOrThrow()
        }
    }

    private val main = Handler(Looper.getMainLooper())
    private val lock = Object()
    private val requests = mutableSetOf<Pending>()
    private var operations = 0
    private var engine: Engine? = null

    @Volatile var cancelled = false
        private set

    override fun exchangeAPDUs(request: String): String =
        ask(exchange, request, 4, 30, "The SIM reader did not answer within 30 seconds.") as? String
            ?: throw Exception("The SIM bridge returned an invalid reply.")

    override fun storeSMS(event: String) {
        if (ask(store, event, 8, 5, "SMS storage did not commit within 5 seconds.") != true) {
            throw Exception("SMS was not confirmed saved.")
        }
    }

    override fun onEvent(json: String) {
        main.post { if (!cancelled) event(json) }
    }

    private fun ask(send: DartRequest, json: String, limit: Int, seconds: Long, timeout: String): Any? {
        check(Looper.myLooper() != Looper.getMainLooper()) { "A SIM request cannot block the UI thread." }
        val pending = Pending()
        synchronized(lock) {
            if (cancelled || requests.size >= limit) {
                throw Exception("SIM session cancelled or request limit reached.")
            }
            requests += pending
        }
        try {
            main.post {
                if (cancelled) pending.complete(Result.failure(Exception(CANCELLED)))
                else send(json) { pending.complete(it) }
            }
            return pending.await(seconds, timeout)
        } finally {
            synchronized(lock) { requests -= pending }
        }
    }

    /** False when the session was cancelled first; the caller then stops [value]. */
    fun attach(value: Engine): Boolean = synchronized(lock) {
        if (!cancelled) engine = value
        !cancelled
    }

    fun engine(): Engine? = synchronized(lock) { engine }

    fun cancel() {
        val waiting = synchronized(lock) {
            cancelled = true
            requests.toList().also { requests.clear() }
        }
        waiting.forEach { it.complete(Result.failure(Exception(CANCELLED))) }
    }

    /** Counts work that must drain before the reader is released. */
    fun begin() = synchronized(lock) { operations++ }

    fun end() = synchronized(lock) {
        operations--
        lock.notifyAll()
    }

    fun awaitIdle() = synchronized(lock) { while (operations > 0) lock.wait() }

    companion object {
        const val CANCELLED = "SIM session was cancelled."
    }
}
