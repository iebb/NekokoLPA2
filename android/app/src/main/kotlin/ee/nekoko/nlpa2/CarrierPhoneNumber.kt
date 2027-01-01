package ee.nekoko.nlpa2

import android.content.Context
import android.os.Build
import android.telephony.SubscriptionInfo
import android.telephony.SubscriptionManager
import android.telephony.TelephonyManager
import androidx.annotation.RequiresApi

/**
 * Reads and writes the Android-side "carrier" phone number of the active
 * subscription that belongs to a profile, via the public Android 13+ API
 * [SubscriptionManager.setCarrierPhoneNumber].
 *
 * The value lives in the Android subscription database
 * (`numberFromCarrier`); it is only a display number. Nothing on the card
 * is touched: EF-MSISDN and IMS registration are left alone, and passing
 * an empty string removes the value again.
 *
 * Android only accepts the write from an app holding carrier privileges
 * for that subscription, which is exactly what an LPA has on a removable
 * eUICC. No Android permission is requested: with carrier privileges,
 * [SubscriptionManager.getActiveSubscriptionInfoList] returns the
 * accessible records and [SubscriptionManager.getPhoneNumber] is allowed.
 *
 * The subscription is always resolved by ICCID, so a call can never
 * modify a different profile's line.
 */
object CarrierPhoneNumber {

    const val ERROR_UNSUPPORTED = "UNSUPPORTED_ANDROID_VERSION"
    const val ERROR_INVALID_NUMBER = "INVALID_NUMBER"
    const val ERROR_SUBSCRIPTION_NOT_FOUND = "SUBSCRIPTION_NOT_FOUND"
    const val ERROR_NO_CARRIER_PRIVILEGES = "NO_CARRIER_PRIVILEGES"
    const val ERROR_SECURITY_EXCEPTION = "SECURITY_EXCEPTION"
    const val ERROR_NOT_AVAILABLE = "NOT_AVAILABLE"

    class CarrierPhoneNumberException(val code: String, message: String) :
            RuntimeException(message)

    data class Info(
            val supported: Boolean,
            val subscriptionId: Int?,
            val hasCarrierPrivileges: Boolean,
            val uiccNumber: String?,
            val carrierNumber: String?,
            val imsNumber: String?
    ) {
        fun toMap(): Map<String, Any?> =
                mapOf(
                        "supported" to supported,
                        "subscriptionId" to subscriptionId,
                        "hasCarrierPrivileges" to hasCarrierPrivileges,
                        "uiccNumber" to uiccNumber,
                        "carrierNumber" to carrierNumber,
                        "imsNumber" to imsNumber
                )
    }

    /**
     * Canonical ICCID form for comparison: no spaces, upper case, and the
     * single trailing 'F' filler nibble of a 19-digit ICCID removed.
     * Android and the card do not agree on whether the filler is present.
     */
    fun normalizeIccid(iccid: String): String {
        val compact = iccid.replace(" ", "").uppercase()
        return if (compact.endsWith("F")) compact.dropLast(1) else compact
    }

    fun iccidMatches(a: String, b: String): Boolean {
        val left = normalizeIccid(a)
        val right = normalizeIccid(b)
        return left.isNotEmpty() && left == right
    }

    /** Strips the separators users type into phone numbers. */
    fun stripNumber(number: String): String = number.replace(" ", "").replace("-", "")

    /**
     * E.164 validation. An empty string is only valid when [allowEmpty]
     * is set, where it means "clear the carrier number".
     */
    fun isValidE164(number: String, allowEmpty: Boolean = false): Boolean {
        val stripped = stripNumber(number)
        if (stripped.isEmpty()) return allowEmpty
        return Regex("""^\+[1-9]\d{6,14}$""").matches(stripped)
    }

    fun info(context: Context, iccid: String): Info {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            return Info(
                    supported = false,
                    subscriptionId = null,
                    hasCarrierPrivileges = false,
                    uiccNumber = null,
                    carrierNumber = null,
                    imsNumber = null
            )
        }
        return infoApi33(context, iccid)
    }

    /**
     * Sets the carrier number of the subscription matching [iccid], or
     * clears it when [number] is empty. Returns the state read back
     * afterwards.
     */
    fun set(context: Context, iccid: String, number: String): Info {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            throw CarrierPhoneNumberException(
                    ERROR_UNSUPPORTED,
                    "Setting a carrier phone number requires Android 13 or later"
            )
        }
        if (!isValidE164(number, allowEmpty = true)) {
            throw CarrierPhoneNumberException(
                    ERROR_INVALID_NUMBER,
                    "Not a valid E.164 phone number: $number"
            )
        }
        return setApi33(context, iccid, stripNumber(number))
    }

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun subscriptionManager(context: Context): SubscriptionManager =
            context.getSystemService(Context.TELEPHONY_SUBSCRIPTION_SERVICE)
                    as? SubscriptionManager
                    ?: throw CarrierPhoneNumberException(
                            ERROR_NOT_AVAILABLE,
                            "SubscriptionManager not available"
                    )

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun resolve(context: Context, iccid: String): SubscriptionInfo? =
            subscriptionManager(context).activeSubscriptionInfoList?.firstOrNull {
                iccidMatches(it.iccId ?: "", iccid)
            }

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun hasCarrierPrivileges(context: Context, subscriptionId: Int): Boolean {
        val telephonyManager =
                context.getSystemService(Context.TELEPHONY_SERVICE) as? TelephonyManager
                        ?: return false
        return try {
            telephonyManager.createForSubscriptionId(subscriptionId).hasCarrierPrivileges()
        } catch (e: Exception) {
            false
        }
    }

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun phoneNumber(
            subscriptionManager: SubscriptionManager,
            subscriptionId: Int,
            source: Int
    ): String? =
            try {
                subscriptionManager.getPhoneNumber(subscriptionId, source)?.ifEmpty { null }
            } catch (e: Exception) {
                null
            }

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun infoApi33(context: Context, iccid: String): Info {
        val subscription =
                resolve(context, iccid)
                        ?: return Info(
                                supported = true,
                                subscriptionId = null,
                                hasCarrierPrivileges = false,
                                uiccNumber = null,
                                carrierNumber = null,
                                imsNumber = null
                        )
        val subscriptionManager = subscriptionManager(context)
        val subscriptionId = subscription.subscriptionId
        return Info(
                supported = true,
                subscriptionId = subscriptionId,
                hasCarrierPrivileges = hasCarrierPrivileges(context, subscriptionId),
                uiccNumber =
                        phoneNumber(
                                subscriptionManager,
                                subscriptionId,
                                SubscriptionManager.PHONE_NUMBER_SOURCE_UICC
                        ),
                carrierNumber =
                        phoneNumber(
                                subscriptionManager,
                                subscriptionId,
                                SubscriptionManager.PHONE_NUMBER_SOURCE_CARRIER
                        ),
                imsNumber =
                        phoneNumber(
                                subscriptionManager,
                                subscriptionId,
                                SubscriptionManager.PHONE_NUMBER_SOURCE_IMS
                        )
        )
    }

    @RequiresApi(Build.VERSION_CODES.TIRAMISU)
    private fun setApi33(context: Context, iccid: String, number: String): Info {
        val subscription =
                resolve(context, iccid)
                        ?: throw CarrierPhoneNumberException(
                                ERROR_SUBSCRIPTION_NOT_FOUND,
                                "No active Android subscription matches this profile"
                        )
        val subscriptionId = subscription.subscriptionId
        if (!hasCarrierPrivileges(context, subscriptionId)) {
            throw CarrierPhoneNumberException(
                    ERROR_NO_CARRIER_PRIVILEGES,
                    "This app does not have carrier privileges for subscription " +
                            "$subscriptionId, so Android would reject the change"
            )
        }
        try {
            subscriptionManager(context).setCarrierPhoneNumber(subscriptionId, number)
        } catch (e: SecurityException) {
            throw CarrierPhoneNumberException(
                    ERROR_SECURITY_EXCEPTION,
                    e.message ?: "Android rejected the carrier phone number change"
            )
        }
        return infoApi33(context, iccid)
    }
}
