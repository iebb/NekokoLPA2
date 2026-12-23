package proletarius.vowifi

import android.annotation.SuppressLint
import android.content.Context
import android.media.AudioAttributes
import android.media.AudioDeviceCallback
import android.media.AudioDeviceInfo
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioRecord
import android.media.AudioTrack
import android.media.MediaRecorder
import android.media.audiofx.AcousticEchoCanceler
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import java.util.concurrent.Executors

/**
 * Carries call audio as 8 kHz mono PCM16 in 20 ms frames; Android converts to
 * the device's own format. Opening and closing runs on [worker], capture on its
 * own thread, and playback on the caller of [receive].
 */
@Suppress("DEPRECATION") // The replacements need Android 8 or 12; the app starts at 7.
internal class VowifiAudio(context: Context, private val onError: (Throwable) -> Unit) {
    private class Streams(val record: AudioRecord, val track: AudioTrack, val echo: AcousticEchoCanceler?) {
        @Volatile var running = true
        lateinit var capture: Thread
    }

    private val main = Handler(Looper.getMainLooper())
    private val worker = Executors.newSingleThreadExecutor { Thread(it, "vowifi-audio") }
    private val manager = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
    private val proximity = (context.getSystemService(Context.POWER_SERVICE) as PowerManager).run {
        if (isWakeLockLevelSupported(PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK)) {
            newWakeLock(PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK, "nekokolpa:vowifi-call")
                .apply { setReferenceCounted(false) }
        } else {
            null
        }
    }
    private val focusListener = AudioManager.OnAudioFocusChangeListener { }
    private val devices = object : AudioDeviceCallback() {
        override fun onAudioDevicesAdded(added: Array<out AudioDeviceInfo>?) = reroute()
        override fun onAudioDevicesRemoved(removed: Array<out AudioDeviceInfo>?) = reroute()
        private fun reroute() {
            // Refused only when the plugin is already shut down.
            runCatching { worker.execute { if (streams != null) route() } }
        }
    }

    @Volatile private var streams: Streams? = null
    @Volatile private var transmit: ((ByteArray) -> Unit)? = null
    @Volatile private var muted = false
    @Volatile private var speaker = false
    private var wanted = false // worker only

    fun attach(transmit: (ByteArray) -> Unit) {
        this.transmit = transmit
    }

    fun setMediaReady(ready: Boolean) = worker.execute {
        if (ready == wanted) return@execute
        wanted = ready
        if (ready) open() else close()
    }

    fun setMuted(value: Boolean) {
        muted = value
    }

    /** Mute and speaker choices belong to one call. */
    fun resetControls() {
        muted = false
        speaker = false
    }

    fun setSpeaker(enabled: Boolean) {
        speaker = enabled
        worker.execute { if (streams != null) route() }
    }

    fun controlState(): Map<String, Any> = mapOf("muted" to muted, "speaker" to speaker)

    fun stop() {
        transmit = null
        resetControls()
        setMediaReady(false)
    }

    fun dispose() {
        stop()
        worker.shutdown()
    }

    /** Never waits for the speaker: a late frame is dropped, not queued. */
    fun receive(frame: ByteArray) {
        val current = streams ?: return
        if (frame.size != FRAME_BYTES || !current.running) return
        try {
            current.track.write(frame, 0, frame.size, AudioTrack.WRITE_NON_BLOCKING)
        } catch (_: IllegalStateException) {
            // Released while this frame was on its way.
        }
    }

    @SuppressLint("MissingPermission") // The plugin asks before a call is dialled or answered.
    private fun open() {
        var record: AudioRecord? = null
        var track: AudioTrack? = null
        try {
            manager.requestAudioFocus(
                focusListener, AudioManager.STREAM_VOICE_CALL, AudioManager.AUDIOFOCUS_GAIN_TRANSIENT
            )
            manager.mode = AudioManager.MODE_IN_COMMUNICATION
            route()
            val input = AudioRecord(
                MediaRecorder.AudioSource.VOICE_COMMUNICATION, SAMPLE_RATE,
                AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT,
                maxOf(
                    AudioRecord.getMinBufferSize(
                        SAMPLE_RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT
                    ),
                    FRAME_BYTES * 4
                )
            )
            record = input
            val output = AudioTrack(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_VOICE_COMMUNICATION)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                    .build(),
                AudioFormat.Builder()
                    .setSampleRate(SAMPLE_RATE)
                    .setChannelMask(AudioFormat.CHANNEL_OUT_MONO)
                    .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                    .build(),
                maxOf(
                    AudioTrack.getMinBufferSize(
                        SAMPLE_RATE, AudioFormat.CHANNEL_OUT_MONO, AudioFormat.ENCODING_PCM_16BIT
                    ),
                    FRAME_BYTES * 6
                ),
                AudioTrack.MODE_STREAM, AudioManager.AUDIO_SESSION_ID_GENERATE
            )
            track = output
            check(input.state == AudioRecord.STATE_INITIALIZED && output.state == AudioTrack.STATE_INITIALIZED) {
                "No microphone audio route is available."
            }
            val echo = if (AcousticEchoCanceler.isAvailable()) {
                AcousticEchoCanceler.create(input.audioSessionId)?.apply { enabled = true }
            } else {
                null
            }
            input.startRecording()
            output.play()
            val opened = Streams(input, output, echo)
            opened.capture = Thread({ capture(opened) }, "vowifi-microphone")
            streams = opened
            opened.capture.start()
            manager.registerAudioDeviceCallback(devices, main)
        } catch (error: Exception) {
            if (streams == null) {
                record?.release()
                track?.release()
            }
            close()
            onError(error)
        }
    }

    private fun close() {
        val current = streams
        streams = null
        if (current != null) {
            manager.unregisterAudioDeviceCallback(devices)
            current.running = false
            runCatching { current.record.stop() }
            runCatching { current.capture.join(500) }
            runCatching { current.track.pause() }
            current.echo?.release()
            current.record.release()
            current.track.release()
        }
        proximity?.release()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            manager.clearCommunicationDevice()
        } else {
            manager.isSpeakerphoneOn = false
            if (manager.isBluetoothScoOn) {
                manager.isBluetoothScoOn = false
                manager.stopBluetoothSco()
            }
        }
        manager.mode = AudioManager.MODE_NORMAL
        manager.abandonAudioFocus(focusListener)
    }

    private fun capture(current: Streams) {
        android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_URGENT_AUDIO)
        val frame = ByteArray(FRAME_BYTES)
        try {
            while (current.running) {
                var filled = 0
                while (filled < frame.size && current.running) {
                    val count = current.record.read(frame, filled, frame.size - filled)
                    if (count <= 0) {
                        check(!current.running) { "The microphone stopped ($count)." }
                        return
                    }
                    filled += count
                }
                if (!current.running) return
                if (muted) frame.fill(0)
                transmit?.invoke(frame)
            }
        } catch (error: Exception) {
            if (current.running) onError(error)
        }
    }

    /** A headset wins over the earpiece; the speaker is only used on request. */
    private fun route() {
        val handset: Boolean
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val available = manager.availableCommunicationDevices
            val order = if (speaker) listOf(AudioDeviceInfo.TYPE_BUILTIN_SPEAKER) else HEADSETS + AudioDeviceInfo.TYPE_BUILTIN_EARPIECE
            val device = order.firstNotNullOfOrNull { type -> available.firstOrNull { it.type == type } }
            if (device != null) manager.setCommunicationDevice(device)
            handset = device?.type == AudioDeviceInfo.TYPE_BUILTIN_EARPIECE
        } else {
            val outputs = manager.getDevices(AudioManager.GET_DEVICES_OUTPUTS).map { it.type }
            val bluetooth = !speaker && manager.isBluetoothScoAvailableOffCall &&
                AudioDeviceInfo.TYPE_BLUETOOTH_SCO in outputs
            if (bluetooth && !manager.isBluetoothScoOn) {
                manager.startBluetoothSco()
                manager.isBluetoothScoOn = true
            } else if (!bluetooth && manager.isBluetoothScoOn) {
                manager.isBluetoothScoOn = false
                manager.stopBluetoothSco()
            }
            manager.isSpeakerphoneOn = speaker
            handset = !speaker && outputs.none { it in HEADSETS }
        }
        // Held to the ear, the screen turns off without pausing the app, which
        // would take the microphone away.
        if (handset) proximity?.acquire(MAX_CALL_MILLIS) else proximity?.release()
    }

    companion object {
        const val SAMPLE_RATE = 8000
        const val FRAME_BYTES = 320
        private const val MAX_CALL_MILLIS = 6 * 60 * 60 * 1000L
        private val HEADSETS = listOf(
            AudioDeviceInfo.TYPE_BLE_HEADSET,
            AudioDeviceInfo.TYPE_BLUETOOTH_SCO,
            AudioDeviceInfo.TYPE_USB_HEADSET,
            AudioDeviceInfo.TYPE_WIRED_HEADSET,
            AudioDeviceInfo.TYPE_WIRED_HEADPHONES,
        )
    }
}
