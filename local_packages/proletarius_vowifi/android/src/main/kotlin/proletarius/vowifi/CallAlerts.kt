package proletarius.vowifi

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.media.AudioAttributes
import android.media.AudioManager
import android.media.Ringtone
import android.media.RingtoneManager
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import java.util.UUID

/** Rings, and shows the call in a notification with its controls. */
@Suppress("DEPRECATION") // Vibrator and Notification.Builder forms for Android 7.
internal class CallAlerts(private val context: Context, private val onEnd: () -> Unit) {
    var labels: Map<String, String> = emptyMap()
    private val notifications = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
    private val vibrator = context.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
    // The activity is exported: only this notification may answer a call.
    private val answerToken = UUID.randomUUID().toString()
    private var ringtone: Ringtone? = null
    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) = onEnd()
    }

    init {
        val filter = IntentFilter(endAction)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            context.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED)
        } else {
            // Only this app can hold the PendingIntent; a forged broadcast could
            // at most hang up.
            context.registerReceiver(receiver, filter)
        }
    }

    private val endAction get() = "${context.packageName}.vowifi.END_CALL"

    fun show(alert: CallTracker.Alert, peer: String) {
        if (alert == CallTracker.Alert.RINGING) ring() else silence()
        if (alert == CallTracker.Alert.NONE) {
            notifications.cancel(NOTIFICATION)
            return
        }
        val ringing = alert == CallTracker.Alert.RINGING
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            notifications.createNotificationChannel(
                NotificationChannel(CHANNEL, label("title"), NotificationManager.IMPORTANCE_HIGH)
                    .apply { setSound(null, null) }
            )
            Notification.Builder(context, CHANNEL)
        } else {
            Notification.Builder(context).setPriority(Notification.PRIORITY_HIGH)
        }
        builder.setSmallIcon(android.R.drawable.stat_sys_phone_call)
            .setContentTitle(label(if (ringing) "incoming" else "title"))
            .setContentText(peer)
            .setCategory(Notification.CATEGORY_CALL)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setShowWhen(false)
            .setContentIntent(open(answer = false))
        val end = PendingIntent.getBroadcast(
            context, 0, Intent(endAction).setPackage(context.packageName), PendingIntent.FLAG_IMMUTABLE
        )
        builder.addAction(action(if (ringing) "decline" else "hangUp", end))
        // Answering opens the app: Android gives the microphone only to a visible app.
        if (ringing) builder.addAction(action("answer", open(answer = true)))
        notifications.notify(NOTIFICATION, builder.build())
    }

    fun isAnswer(intent: Intent) = intent.getStringExtra(EXTRA_ANSWER) == answerToken

    fun dispose() {
        silence()
        notifications.cancel(NOTIFICATION)
        runCatching { context.unregisterReceiver(receiver) }
    }

    private fun label(key: String) = labels[key] ?: FALLBACK.getValue(key)

    private fun action(label: String, intent: PendingIntent) =
        Notification.Action.Builder(null as android.graphics.drawable.Icon?, label(label), intent).build()

    private fun open(answer: Boolean): PendingIntent {
        val intent = (context.packageManager.getLaunchIntentForPackage(context.packageName) ?: Intent())
            .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP)
            .putExtra(EXTRA_ANSWER, if (answer) answerToken else null)
        return PendingIntent.getActivity(
            context, if (answer) 1 else 2, intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
    }

    private fun ring() {
        if (ringtone != null) return
        ringtone = RingtoneManager.getRingtone(
            context, RingtoneManager.getActualDefaultRingtoneUri(context, RingtoneManager.TYPE_RINGTONE)
        )?.apply {
            audioAttributes = AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_NOTIFICATION_RINGTONE)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build()
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) isLooping = true
            runCatching { play() }
        }
        val audio = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        if (audio.ringerMode == AudioManager.RINGER_MODE_SILENT) return
        val pattern = longArrayOf(0, 1000, 1000)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vibrator.vibrate(VibrationEffect.createWaveform(pattern, 0))
        } else {
            vibrator.vibrate(pattern, 0)
        }
    }

    private fun silence() {
        ringtone?.let { runCatching { it.stop() } }
        ringtone = null
        vibrator.cancel()
    }

    companion object {
        private const val EXTRA_ANSWER = "proletarius.vowifi.answer"
        private const val CHANNEL = "vowifi_calls"
        private const val NOTIFICATION = 0x766f
        private val FALLBACK = mapOf(
            "title" to "Wi-Fi calling", "incoming" to "Incoming call",
            "answer" to "Answer", "decline" to "Decline", "hangUp" to "Hang up",
        )
    }
}
