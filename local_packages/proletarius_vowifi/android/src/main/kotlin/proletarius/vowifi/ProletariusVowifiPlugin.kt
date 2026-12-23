package proletarius.vowifi

import android.Manifest
import android.app.Activity
import android.app.Application
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.net.Network
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.WindowManager
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import mobilecore.Mobilecore
import org.json.JSONException
import org.json.JSONObject

/**
 * Runs the Go IMS engine for lib/vowifi/. The channel protocol is the one the
 * iOS plugin implements; see README.md. State is owned by the main thread, and
 * engine calls run on [control], or [ending] for hanging up.
 */
class ProletariusVowifiPlugin : FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler,
    PluginRegistry.RequestPermissionsResultListener, PluginRegistry.NewIntentListener,
    Application.ActivityLifecycleCallbacks {
    private val main = Handler(Looper.getMainLooper())
    private val calls = CallTracker()
    private lateinit var context: Context
    private lateinit var channel: MethodChannel
    private lateinit var secrets: VowifiSecrets
    private lateinit var audio: VowifiAudio
    private lateinit var alerts: CallAlerts
    private lateinit var control: ExecutorService
    private lateinit var ending: ExecutorService
    private lateinit var stopping: ExecutorService

    private var detached = true
    private var session: VowifiSession? = null
    private var retiring: VowifiSession? = null
    private val stopWaiters = mutableListOf<MethodChannel.Result>()
    private var pendingCommands = 0
    private var bridging = false
    private var cachedStatus = status("idle", 0)

    private var binding: ActivityPluginBinding? = null
    private var permissionReply: ((Boolean) -> Unit)? = null

    // Connection checks after the app returns or the network changes.
    private var checkable = false
    private var background = false
    private var pendingCheck: String? = null
    private var network: Network? = null
    private val runCheck = Runnable { checkConnection() }
    private val networkCallback = object : ConnectivityManager.NetworkCallback() {
        override fun onAvailable(available: Network) {
            main.post {
                val changed = network != null && network != available
                network = available // the first one is only a baseline
                if (changed) requestCheck("network_changed")
            }
        }
    }

    override fun onAttachedToEngine(engine: FlutterPlugin.FlutterPluginBinding) {
        context = engine.applicationContext
        detached = false
        control = Executors.newSingleThreadExecutor { Thread(it, "vowifi-control") }
        ending = Executors.newSingleThreadExecutor { Thread(it, "vowifi-call-ending") }
        stopping = Executors.newSingleThreadExecutor { Thread(it, "vowifi-stop") }
        secrets = VowifiSecrets(context)
        audio = VowifiAudio(context) { error -> main.post { audioFailed(error) } }
        alerts = CallAlerts(context) { hangUp() }
        channel = MethodChannel(engine.binaryMessenger, "proletarius/vowifi")
        channel.setMethodCallHandler(this)
        connectivity().registerDefaultNetworkCallback(networkCallback)
        (context as Application).registerActivityLifecycleCallbacks(this)
    }

    override fun onDetachedFromEngine(engine: FlutterPlugin.FlutterPluginBinding) {
        stop(null)
        detached = true
        main.removeCallbacks(runCheck)
        channel.setMethodCallHandler(null)
        runCatching { connectivity().unregisterNetworkCallback(networkCallback) }
        (context as Application).unregisterActivityLifecycleCallbacks(this)
        alerts.dispose()
        audio.dispose()
        // Work already queued still runs, including the teardown above.
        listOf(control, ending, stopping).forEach { it.shutdown() }
    }

    private fun connectivity() =
        context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "reduceTransparency" -> result.success(false)
            "status" -> refreshStatus(result)
            "loadSecret" -> result.success(secrets.load(call.arguments as String))
            "saveSecret" -> answer(result, runCatching {
                secrets.save(call.argument<String>("key")!!, call.argument<String>("value")!!)
                null
            })
            "callLabels" -> {
                alerts.labels = call.arguments<Map<String, String>>().orEmpty()
                result.success(null)
            }
            "stop" -> stop(result)
            "start" -> {
                val config = json(call.arguments)
                    ?: return fail(result, "start requires a JSON object string.")
                start(call.arguments as String, config, result)
            }
            "command" -> {
                val command = json(call.arguments)?.takeIf { it.optString("action").isNotEmpty() }
                    ?: return fail(result, "command requires a JSON action object string.")
                command(command) { answer(result, it) }
            }
            else -> result.notImplemented()
        }
    }

    private fun command(command: JSONObject, done: (Result<Any?>) -> Unit) {
        val current = session
        when (command.getString("action")) {
            "readCard" -> if (current == null) readCard(command, done) else execute(command, done)
            "speaker" -> {
                audio.setSpeaker(command.optBoolean("enabled"))
                done(Result.success("{}"))
            }
            "mute" -> {
                if (!calls.hasCall) return done(failure("There is no active call to mute."))
                val muted = command.optBoolean("enabled")
                audio.setMuted(muted)
                emit(JSONObject().put("type", "audio").put("muted", muted))
                done(Result.success("{}"))
            }
            "dial" -> {
                if (current == null || current.cardOnly) return done(failure("Connect VoWiFi before calling."))
                if (calls.hasCall) return done(failure("A call is already in progress."))
                withMicrophone { granted ->
                    when {
                        session !== current -> done(failure("VoWiFi session changed."))
                        !granted -> done(failure("Microphone permission is required to make a call."))
                        else -> {
                            audio.resetControls()
                            execute(command, done)
                        }
                    }
                }
            }
            "answer" -> {
                if (calls.alert != CallTracker.Alert.RINGING) {
                    return done(failure("There is no incoming call to answer."))
                }
                withMicrophone { granted ->
                    when {
                        // The caller can give up while the permission is asked.
                        session !== current || calls.alert != CallTracker.Alert.RINGING ->
                            done(failure("There is no incoming call to answer."))
                        !granted -> done(failure("Microphone permission is required to answer."))
                        else -> execute(command, done)
                    }
                }
            }
            else -> execute(command, done)
        }
    }

    private fun execute(command: JSONObject, done: (Result<Any?>) -> Unit) {
        val current = session ?: return done(failure("VoWiFi is not connected."))
        if (pendingCommands >= 8) return done(failure("Too many pending VoWiFi actions."))
        pendingCommands++
        if (!command.has("generation")) command.put("generation", current.generation)
        val worker = if (command.getString("action") in setOf("hangup", "reject")) ending else control
        run(worker, current, { engine -> engine.command(command.toString()) }) { response ->
            pendingCommands--
            done(if (session === current) response else failure("VoWiFi session changed."))
        }
    }

    /** Calls the engine on [worker] and delivers the outcome on the main thread. */
    private fun run(
        worker: ExecutorService,
        current: VowifiSession,
        work: (mobilecore.Engine) -> Any?,
        done: (Result<Any?>) -> Unit,
    ) {
        current.begin()
        worker.execute {
            val response = runCatching {
                val engine = current.engine()
                if (current.cancelled || engine == null) throw Exception(VowifiSession.CANCELLED)
                work(engine)
            }
            current.end()
            main.post { done(response) }
        }
    }

    private fun newSession(generation: Long, cardOnly: Boolean): VowifiSession {
        lateinit var created: VowifiSession
        fun request(method: String): DartRequest = { json, reply ->
            if (session !== created || json(json)?.optLong("generation") != generation) {
                reply(failure("SIM session changed."))
            } else {
                channel.invokeMethod(method, json, object : MethodChannel.Result {
                    override fun success(value: Any?) = reply(Result.success(value))
                    override fun error(code: String, message: String?, details: Any?) =
                        reply(failure(message ?: code))
                    override fun notImplemented() = reply(failure("The SIM bridge is unavailable."))
                })
            }
        }
        created = VowifiSession(generation, cardOnly, request("exchangeAPDUs"), request("storeSMS")) { event ->
            if (session === created) handleEvent(event)
        }
        session = created
        checkable = false
        pendingCheck = null
        return created
    }

    private fun handleEvent(text: String) {
        val event = json(text) ?: return
        if (event.optString("type") == "status") {
            cachedStatus = text
            if (event.optString("phase") in setOf("failed", "stopped")) endCall() else updateCall(event)
        }
        channel.invokeMethod("event", text)
    }

    private fun updateCall(status: JSONObject) {
        val call = status.optJSONObject("call") ?: return
        val hadCall = calls.hasCall
        val changed = calls.update(
            CallTracker.Snapshot(
                id = call.optString("call_id"),
                state = call.optString("state"),
                direction = call.optString("direction"),
                peer = call.optString("peer"),
                mediaReady = call.optBoolean("media_ready"),
                bridged = status.optBoolean("bridged"),
            )
        )
        if (!changed) return
        // An outgoing call already reset its controls when it was dialled.
        if (!hadCall && calls.alert == CallTracker.Alert.RINGING) audio.resetControls()
        presentCall()
    }

    private fun endCall() {
        if (!calls.hasCall) return
        calls.end()
        presentCall()
    }

    private fun presentCall() {
        alerts.show(calls.alert, calls.peer)
        audio.setMediaReady(calls.mediaReady)
        updateScreen()
    }

    private fun hangUp() {
        val action = if (calls.alert == CallTracker.Alert.RINGING) "reject" else "hangup"
        execute(JSONObject().put("action", action)) { response ->
            response.exceptionOrNull()?.let { reportError("call", it) }
        }
    }

    private fun audioFailed(error: Throwable) {
        reportError("audio", error)
        if (calls.hasCall) hangUp()
    }

    /** Android suspends an app behind a locked screen, and a bridge with it. */
    private fun updateScreen() {
        val window = binding?.activity?.window ?: return
        if (session != null && (bridging || calls.hasCall)) {
            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        }
    }

    private fun refreshStatus(result: MethodChannel.Result) {
        val current = session
        if (current?.engine() == null) return result.success(cachedStatus)
        run(control, current, { it.status() }) { response ->
            val snapshot = json(response.getOrNull())
            if (session === current && snapshot != null) {
                cachedStatus = snapshot.put("audio", JSONObject(audio.controlState())).toString()
            }
            result.success(cachedStatus)
        }
    }

    private fun start(text: String, config: JSONObject, result: MethodChannel.Result) {
        if (session != null || retiring != null) {
            return fail(result, "Stop the current VoWiFi session before connecting.")
        }
        val generation = config.optLong("generation")
        val current = newSession(generation, cardOnly = false)
        emitStatus("sim", generation)
        launch(current, { engine ->
            engine.start(text)
            if (current.cancelled) throw Exception("Connection cancelled.")
            engine.status()
        }) { response ->
            val failure = response.exceptionOrNull()
            if (failure != null) {
                if (session === current) {
                    session = null
                    emitStatus("failed", generation, failure.message)
                }
                return@launch fail(result, failure.message)
            }
            if (session !== current) return@launch fail(result, "Connection cancelled.")
            val engine = current.engine()!!
            audio.attach { frame -> if (!current.cancelled) engine.writePCM(frame) }
            Thread({
                // ReadPCM waits at most 500 ms, so a cancelled session ends soon.
                while (!current.cancelled) engine.readPCM()?.let(audio::receive)
            }, "vowifi-playback").apply { priority = Thread.MAX_PRIORITY }.start()
            bridging = config.optJSONObject("sip")?.optBoolean("enabled") == true
            updateScreen()
            checkable = true
            scheduleCheck()
            result.success(response.getOrNull())
        }
    }

    private fun readCard(command: JSONObject, done: (Result<Any?>) -> Unit) {
        if (retiring != null) return done(failure("VoWiFi teardown must finish before reading the SIM."))
        val current = newSession(command.optLong("generation"), cardOnly = true)
        launch(current, { engine -> engine.command(command.toString()) }, stopAfter = true) { response ->
            if (session !== current) return@launch done(failure("SIM session changed."))
            session = null
            done(response)
        }
    }

    /** Creates the engine, and stops it again after a failure or when asked. */
    private fun launch(
        current: VowifiSession,
        work: (mobilecore.Engine) -> Any?,
        stopAfter: Boolean = false,
        done: (Result<Any?>) -> Unit,
    ) {
        current.begin()
        control.execute {
            // Loading the native library can fail with an Error.
            val response = runCatching {
                val engine = Mobilecore.newEngine(current)
                if (!current.attach(engine)) {
                    engine.stop()
                    throw Exception("Connection cancelled.")
                }
                work(engine)
            }
            if (stopAfter || response.isFailure) {
                current.cancel()
                runCatching { current.engine()?.stop() }
            }
            current.end()
            main.post { done(response) }
        }
    }

    private fun stop(result: MethodChannel.Result?) {
        result?.let(stopWaiters::add)
        checkable = false
        pendingCheck = null
        val current = session
        // All callers wait for the same teardown before Dart frees the reader.
        if (current == null && retiring != null && stopRunning) return
        val target = current ?: retiring
        session = null
        retiring = target
        target?.cancel()
        bridging = false
        audio.stop()
        endCall()
        updateScreen()
        emitStatus("stopped", target?.generation ?: 0)
        if (target == null) return finishStop(null)
        stopRunning = true
        stopping.execute {
            runCatching { target.engine()?.stop() }
            target.awaitIdle()
            // A queued start can attach its engine after the first stop.
            val failure = runCatching { target.engine()?.stop() }.exceptionOrNull()
            main.post {
                stopRunning = false
                if (failure == null) retiring = null else reportError("stop", failure)
                finishStop(failure)
            }
        }
    }

    private var stopRunning = false

    private fun finishStop(failure: Throwable?) {
        val waiters = stopWaiters.toList()
        stopWaiters.clear()
        waiters.forEach { if (failure == null) it.success(cachedStatus) else fail(it, failure.message) }
    }

    private fun requestCheck(reason: String) {
        val current = session ?: return
        if (current.cardOnly) return
        if (pendingCheck != "foreground") pendingCheck = reason
        scheduleCheck()
    }

    private fun scheduleCheck() {
        main.removeCallbacks(runCheck)
        val reason = pendingCheck ?: return
        // Networks often change several times in a row.
        if (checkable && !background) main.postDelayed(runCheck, if (reason == "foreground") 0 else 750)
    }

    /** Asks the engine for its own check; it never ends a call. */
    private fun checkConnection() {
        val reason = pendingCheck ?: return
        val current = session ?: return
        pendingCheck = null
        val request = JSONObject().put("action", "check_connection")
            .put("generation", current.generation).put("reason", reason).toString()
        run(control, current, { it.command(request) }) { }
    }

    override fun onActivityStarted(activity: Activity) {
        if (activity !== binding?.activity || !background) return
        background = false
        requestCheck("foreground")
    }

    override fun onActivityStopped(activity: Activity) {
        if (activity === binding?.activity && !activity.isChangingConfigurations) background = true
    }

    override fun onActivityCreated(activity: Activity, state: Bundle?) = Unit
    override fun onActivityResumed(activity: Activity) = Unit
    override fun onActivityPaused(activity: Activity) = Unit
    override fun onActivitySaveInstanceState(activity: Activity, state: Bundle) = Unit
    override fun onActivityDestroyed(activity: Activity) = Unit

    private fun withMicrophone(done: (Boolean) -> Unit) {
        val permission = Manifest.permission.RECORD_AUDIO
        if (context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED) return done(true)
        val activity = binding?.activity
        if (activity == null || permissionReply != null) return done(false)
        permissionReply = done
        activity.requestPermissions(arrayOf(permission), PERMISSION_REQUEST)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int, permissions: Array<out String>, grantResults: IntArray,
    ): Boolean {
        if (requestCode != PERMISSION_REQUEST) return false
        val reply = permissionReply
        permissionReply = null
        reply?.invoke(grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED)
        return true
    }

    override fun onNewIntent(intent: Intent): Boolean {
        if (!alerts.isAnswer(intent)) return false
        command(JSONObject().put("action", "answer")) { response ->
            response.exceptionOrNull()?.let { reportError("call", it) }
        }
        return true
    }

    override fun onAttachedToActivity(activity: ActivityPluginBinding) {
        binding = activity
        activity.addRequestPermissionsResultListener(this)
        activity.addOnNewIntentListener(this)
        updateScreen()
    }

    override fun onDetachedFromActivity() {
        binding?.removeRequestPermissionsResultListener(this)
        binding?.removeOnNewIntentListener(this)
        binding = null
        val reply = permissionReply
        permissionReply = null
        reply?.invoke(false)
    }

    override fun onReattachedToActivityForConfigChanges(activity: ActivityPluginBinding) = onAttachedToActivity(activity)
    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    private fun status(phase: String, generation: Long, error: String? = null): String =
        JSONObject().put("type", "status").put("phase", phase).put("generation", generation)
            .put("registered", false).put("messaging_ready", false).put("call_ready", false)
            .put("call", JSONObject().put("state", "idle").put("media_ready", false))
            .putOpt("error", error).toString()

    private fun emitStatus(phase: String, generation: Long, error: String? = null) {
        cachedStatus = status(phase, generation, error)
        if (!detached) channel.invokeMethod("event", cachedStatus)
    }

    private fun reportError(source: String, error: Throwable) = emit(
        JSONObject().put("type", "native_error").put("source", source).put("error", error.message ?: "$error")
    )

    private fun emit(event: JSONObject) {
        if (detached) return
        event.put("generation", (session ?: retiring)?.generation ?: 0)
        channel.invokeMethod("event", event.toString())
    }

    private fun answer(result: MethodChannel.Result, response: Result<Any?>) =
        response.fold({ result.success(it) }, { fail(result, it.message ?: "$it") })

    private fun fail(result: MethodChannel.Result, message: String?) =
        result.error("VOWIFI_ERROR", message ?: "VoWiFi failed.", null)

    private companion object {
        const val PERMISSION_REQUEST = 0x766f

        fun failure(message: String): Result<Any?> = Result.failure(Exception(message))

        fun json(value: Any?): JSONObject? = try {
            (value as? String)?.let(::JSONObject)
        } catch (_: JSONException) {
            null
        }
    }
}
