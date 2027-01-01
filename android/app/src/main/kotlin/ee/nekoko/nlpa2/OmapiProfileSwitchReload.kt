package ee.nekoko.nlpa2

import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

internal const val OMAPI_PROFILE_SWITCH_RESPONSE_LOST = "OMAPI_PROFILE_SWITCH_RESPONSE_LOST"

internal class OmapiProfileSwitchReload
private constructor(
        private val slot: Int,
        private val isDisable: Boolean,
        private val disableSettleMillis: Long = DEFAULT_DISABLE_SETTLE_MILLIS,
) {
    private val resetObserved = CountDownLatch(1)
    private val reloaded = CountDownLatch(1)
    private var sawReset = false

    @Synchronized
    fun observe(changedSlot: Int, state: String) {
        if (slot != changedSlot) return
        when (state) {
            "NOT_READY" -> {
                sawReset = true
                resetObserved.countDown()
            }
            // Disabling the last active profile leaves the slot without a SIM app (NOT_READY or
            // ABSENT) and never emits LOADED or LOCKED.
            "ABSENT" ->
                    if (isDisable) {
                        sawReset = true
                        resetObserved.countDown()
                    }
            // LOCKED: the reset finished and the newly enabled profile is waiting for its PIN.
            "LOADED", "LOCKED" -> if (sawReset) reloaded.countDown()
        }
    }

    fun awaitReload(timeoutMillis: Long): Boolean {
        val clampedTimeoutMillis = timeoutMillis.coerceAtLeast(0L)
        val startNanos = System.nanoTime()
        return try {
            if (!isDisable) {
                reloaded.await(clampedTimeoutMillis, TimeUnit.MILLISECONDS)
            } else {
                if (!resetObserved.await(clampedTimeoutMillis, TimeUnit.MILLISECONDS)) {
                    return false
                }
                val elapsedMillis =
                        TimeUnit.NANOSECONDS.toMillis((System.nanoTime() - startNanos).coerceAtLeast(0L))
                val remainingMillis = (clampedTimeoutMillis - elapsedMillis).coerceAtLeast(0L)
                val settleWaitMillis = minOf(disableSettleMillis, remainingMillis)
                if (settleWaitMillis > 0L) {
                    reloaded.await(settleWaitMillis, TimeUnit.MILLISECONDS)
                }
                true
            }
        } catch (_: InterruptedException) {
            Thread.currentThread().interrupt()
            false
        }
    }

    companion object {
        internal const val DEFAULT_DISABLE_SETTLE_MILLIS = 2_000L

        fun forCommand(
                reader: String,
                apdu: ByteArray,
                disableSettleMillis: Long = DEFAULT_DISABLE_SETTLE_MILLIS,
        ): OmapiProfileSwitchReload? {
            val tag = finalSwitchStoreDataTag(apdu) ?: return null
            val index = reader.removePrefix("SIM").takeIf { it != reader }?.toIntOrNull()
            return index?.takeIf { it > 0 }?.let {
                OmapiProfileSwitchReload(
                        slot = it - 1,
                        isDisable = tag == 0x32.toByte(),
                        disableSettleMillis = disableSettleMillis.coerceAtLeast(0L),
                )
            }
        }

        /** Final STORE DATA block carrying ES10c EnableProfile (BF31) or DisableProfile (BF32). */
        private fun finalSwitchStoreDataTag(apdu: ByteArray): Byte? {
            if (apdu.size < 8 ||
                            (apdu[0].toInt() and 0xFC) != 0x80 ||
                            apdu[1] != 0xE2.toByte() ||
                            apdu[2] != 0x91.toByte() ||
                            apdu[3] != 0.toByte() ||
                            apdu[5] != 0xBF.toByte() ||
                            (apdu[6] != 0x31.toByte() && apdu[6] != 0x32.toByte())
            ) return null
            val length = apdu[4].toInt() and 0xFF
            return if (length >= 3 && apdu.size in (5 + length)..(6 + length)) apdu[6] else null
        }
    }
}

/**
 * True only when the service reports every channel closed and still answers for it. Channel.isOpen()
 * also returns false after a Binder failure, whereas isBasicChannel() throws in that case.
 */
internal fun <C> channelsClosedByService(
        channels: Collection<C>,
        isOpen: (C) -> Boolean,
        isBasicChannel: (C) -> Boolean,
): Boolean =
        channels.isNotEmpty() &&
                try {
                    channels.none { isOpen(it) || isBasicChannel(it) }
                } catch (_: Exception) {
                    false
                }
