package proletarius.vowifi

import android.Manifest
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.media.AudioManager
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.platform.app.InstrumentationRegistry
import androidx.test.rule.GrantPermissionRule
import java.net.DatagramPacket
import java.net.DatagramSocket
import java.net.InetAddress
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicInteger
import mobilecore.Mobilecore
import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class VowifiDeviceTest {
    @get:Rule val permissions: GrantPermissionRule =
        GrantPermissionRule.grant(Manifest.permission.RECORD_AUDIO, Manifest.permission.POST_NOTIFICATIONS)

    private val context: Context = InstrumentationRegistry.getInstrumentation().targetContext

    private fun session(
        generation: Long = 7,
        exchange: DartRequest = { _, reply -> reply(Result.failure(Exception("no card"))) },
    ) = VowifiSession(generation, false, exchange, { _, reply -> reply(Result.success(true)) }) { }

    @Test fun secretsSurviveAndCanBeRemoved() {
        VowifiSecrets(context).save("line", "pa55 wörd")
        assertEquals("pa55 wörd", VowifiSecrets(context).load("line"))
        val stored = context.getSharedPreferences("proletarius.vowifi.secrets", Context.MODE_PRIVATE)
        assertFalse(stored.getString("line", "")!!.contains("pa55"))
        VowifiSecrets(context).save("line", "")
        assertNull(VowifiSecrets(context).load("line"))
    }

    @Test fun engineAsksTheReaderAndReportsItsError() {
        val asked = AtomicInteger()
        val session = session(exchange = { json, reply ->
            assertEquals(7, JSONObject(json).getLong("generation"))
            assertTrue(JSONObject(json).getJSONArray("commands").length() > 0)
            asked.incrementAndGet()
            reply(Result.failure(Exception("no card")))
        })
        val engine = Mobilecore.newEngine(session)
        assertTrue(session.attach(engine))
        val failure = runCatching { engine.command("""{"action":"readCard","generation":7}""") }.exceptionOrNull()
        assertTrue("$failure", failure!!.message!!.contains("no card"))
        assertTrue(asked.get() > 0)
        assertEquals("idle", JSONObject(engine.status()).getString("phase"))
        engine.stop()
    }

    @Test fun cancellingReleasesARequestThatDartNeverAnswers() {
        val waiting = CountDownLatch(1)
        val session = session(exchange = { _, _ -> waiting.countDown() })
        val engine = Mobilecore.newEngine(session)
        session.attach(engine)
        val done = CountDownLatch(1)
        Thread {
            runCatching { engine.command("""{"action":"readCard","generation":7}""") }
            done.countDown()
        }.start()
        assertTrue(waiting.await(5, TimeUnit.SECONDS))
        session.cancel()
        assertTrue(done.await(2, TimeUnit.SECONDS))
        engine.stop()
    }

    @Test fun aSessionReachesItsCarrierAddressAndStops() {
        DatagramSocket(0, InetAddress.getByName("127.0.0.1")).use { gateway ->
            gateway.soTimeout = 15_000
            val session = session()
            val engine = Mobilecore.newEngine(session)
            session.attach(engine)
            engine.start(
                JSONObject().put("generation", 7).put("imsi", "001010123456789").put("mcc", "001")
                    .put("mnc", "01").put("usim_aid", "A0000000871002").put("epdg", "127.0.0.1")
                    .put("epdg_port", gateway.localPort).toString()
            )
            val packet = DatagramPacket(ByteArray(2048), 2048)
            gateway.receive(packet)
            assertEquals("IKE_SA_INIT", 34, packet.data[18].toInt())
            assertEquals("ike", JSONObject(engine.status()).getString("phase"))
            val started = System.nanoTime()
            session.cancel()
            engine.stop()
            assertTrue((System.nanoTime() - started) < 5_000_000_000L)
        }
    }

    @Test fun audioDeliversTwentyMillisecondFramesUntilStopped() {
        val manager = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        val errors = mutableListOf<Throwable>()
        val audio = VowifiAudio(context) { synchronized(errors) { errors += it } }
        val frames = AtomicInteger()
        val silent = AtomicInteger()
        audio.attach { frame ->
            assertEquals(VowifiAudio.FRAME_BYTES, frame.size)
            frames.incrementAndGet()
            if (frame.all { it == 0.toByte() }) silent.incrementAndGet()
            audio.receive(frame)
        }
        audio.setMuted(true)
        audio.setMediaReady(true)
        // The median ignores the burst a cold emulator microphone starts with.
        val perSecond = (1..5).map {
            val before = frames.get()
            Thread.sleep(1000)
            frames.get() - before
        }
        assertEquals(emptyList<Throwable>(), errors)
        assertTrue("frames per second: $perSecond", perSecond.sorted()[2] in 45..55)
        assertEquals("muted frames must be silent", frames.get(), silent.get())
        assertEquals(AudioManager.MODE_IN_COMMUNICATION, manager.mode)
        audio.setSpeaker(true)
        assertEquals(true, audio.controlState()["speaker"])
        audio.stop()
        Thread.sleep(700)
        val stopped = frames.get()
        Thread.sleep(300)
        assertEquals(stopped, frames.get())
        assertEquals(AudioManager.MODE_NORMAL, manager.mode)
        assertEquals(false, audio.controlState()["muted"])
        audio.dispose()
    }

    @Test fun callNotificationOffersAnswerAndEnds() {
        val ended = CountDownLatch(1)
        val notifications = context.getSystemService(NotificationManager::class.java)
        lateinit var alerts: CallAlerts
        fun onMain(work: () -> Unit) = InstrumentationRegistry.getInstrumentation().runOnMainSync(work)
        fun shown() = notifications.activeNotifications.map { it.notification }
        onMain {
            alerts = CallAlerts(context) { ended.countDown() }
            alerts.labels = mapOf("answer" to "Annehmen")
            alerts.show(CallTracker.Alert.RINGING, "+15550100")
        }
        Thread.sleep(500)
        assertEquals(listOf("Decline", "Annehmen"), shown().single().actions.map { it.title.toString() })
        assertFalse(alerts.isAnswer(Intent().putExtra("proletarius.vowifi.answer", "guess")))
        assertFalse(alerts.isAnswer(Intent()))
        onMain { alerts.show(CallTracker.Alert.ONGOING, "+15550100") }
        Thread.sleep(500)
        val action = shown().single().actions.single()
        assertEquals("Hang up", action.title.toString())
        action.actionIntent.send()
        assertTrue(ended.await(5, TimeUnit.SECONDS))
        onMain { alerts.show(CallTracker.Alert.NONE, "") }
        Thread.sleep(500)
        assertEquals(0, shown().size)
        onMain { alerts.dispose() }
    }
}
