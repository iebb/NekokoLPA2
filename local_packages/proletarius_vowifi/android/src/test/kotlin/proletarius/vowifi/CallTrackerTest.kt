package proletarius.vowifi

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import proletarius.vowifi.CallTracker.Alert

class CallTrackerTest {
    private val tracker = CallTracker()

    private fun update(
        state: String, id: String = "a", direction: String = "incoming",
        media: Boolean = false, bridged: Boolean = false,
    ) = tracker.update(CallTracker.Snapshot(id, state, direction, "+1", media, bridged))

    @Test fun `rings, connects audio once answered, then ends`() {
        assertTrue(update("incoming"))
        assertEquals(Alert.RINGING, tracker.alert)
        assertFalse(update("incoming"))
        update("incoming", media = true)
        assertFalse(tracker.mediaReady)
        assertTrue(update("active", media = true))
        assertEquals(Alert.ONGOING, tracker.alert)
        assertTrue(tracker.mediaReady)
        assertTrue(update("ended"))
        assertEquals(Alert.NONE, tracker.alert)
        assertFalse(tracker.mediaReady)
    }

    @Test fun `a late snapshot cannot revive or end another call`() {
        update("incoming")
        update("ended")
        assertFalse(update("active"))
        update("outgoing", id = "b", direction = "outgoing")
        assertFalse(update("ended", id = "a"))
        assertTrue(tracker.hasCall)
    }

    @Test fun `a call taken by the SIP server stops ringing without audio here`() {
        update("incoming")
        assertTrue(update("active", media = true, bridged = true))
        assertEquals(Alert.NONE, tracker.alert)
        assertFalse(tracker.mediaReady)
    }

    @Test fun `early media of an outgoing call is audible`() {
        update("early", direction = "outgoing", media = true)
        assertEquals(Alert.ONGOING, tracker.alert)
        assertTrue(tracker.mediaReady)
    }

    @Test fun `an idle snapshot without an id ends the call`() {
        update("active", media = true)
        assertTrue(update("idle", id = ""))
        assertFalse(tracker.hasCall)
    }
}
