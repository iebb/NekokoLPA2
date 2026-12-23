package proletarius.vowifi

/**
 * Follows the engine's call snapshots and says what the phone should do about
 * them. Free of Android classes so that it can be tested on its own.
 */
internal class CallTracker {
    enum class Alert { NONE, RINGING, ONGOING }

    data class Snapshot(
        val id: String,
        val state: String,
        val direction: String,
        val peer: String,
        val mediaReady: Boolean,
        val bridged: Boolean,
    )

    var alert = Alert.NONE
        private set
    var peer = ""
        private set
    var mediaReady = false
        private set
    private var id = ""
    private val finished = ArrayDeque<String>()

    val hasCall get() = alert != Alert.NONE

    /** Returns true when the call presented to the user has changed. */
    fun update(call: Snapshot): Boolean {
        // A late snapshot of a finished call cannot revive it, nor end a newer one.
        if (call.id.isNotEmpty() && call.id in finished) return false
        if (id.isNotEmpty() && call.id.isNotEmpty() && call.id != id) return false
        val before = Triple(alert, peer, mediaReady)
        if (call.bridged || call.state in TERMINAL) {
            // A bridged call is on the SIP side: no ringing or audio here.
            end(remember = !call.bridged)
        } else {
            if (call.id.isNotEmpty()) id = call.id
            if (call.peer.isNotEmpty()) peer = call.peer
            alert = if (call.direction == "incoming" && call.state in RINGING) Alert.RINGING else Alert.ONGOING
            mediaReady = call.mediaReady && call.state in AUDIBLE
        }
        return before != Triple(alert, peer, mediaReady)
    }

    fun end(remember: Boolean = true) {
        if (remember && id.isNotEmpty()) {
            finished.addLast(id)
            if (finished.size > 16) finished.removeFirst()
        }
        alert = Alert.NONE
        peer = ""
        id = ""
        mediaReady = false
    }

    private companion object {
        val TERMINAL = setOf("", "idle", "unavailable", "ended", "failed", "rejected", "busy")
        val RINGING = setOf("incoming", "ringing")
        val AUDIBLE = setOf("early", "connecting", "active")
    }
}
