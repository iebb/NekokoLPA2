package ee.nekoko.nlpa2

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class CarrierPhoneNumberTest {

    @Test
    fun normalizeIccidStripsSpacesAndUppercases() {
        assertEquals("8986001234567890123", CarrierPhoneNumber.normalizeIccid("8986 0012 3456 7890 123"))
        assertEquals("8986001234567890123", CarrierPhoneNumber.normalizeIccid("8986001234567890123f"))
    }

    @Test
    fun normalizeIccidDropsOnlyOneTrailingFiller() {
        assertEquals("123F", CarrierPhoneNumber.normalizeIccid("123FF"))
        assertEquals("", CarrierPhoneNumber.normalizeIccid("F"))
        assertEquals("", CarrierPhoneNumber.normalizeIccid(""))
    }

    @Test
    fun iccidMatchesIgnoresFillerAndSpacing() {
        assertTrue(
                CarrierPhoneNumber.iccidMatches(
                        "8986001234567890123F",
                        "8986 0012 3456 7890 123"
                )
        )
        assertFalse(
                CarrierPhoneNumber.iccidMatches(
                        "8986001234567890123",
                        "8986001234567890999"
                )
        )
        assertFalse(CarrierPhoneNumber.iccidMatches("", ""))
        assertFalse(CarrierPhoneNumber.iccidMatches("", "8986001234567890123"))
    }

    @Test
    fun validE164NumbersAreAccepted() {
        assertTrue(CarrierPhoneNumber.isValidE164("+37251234567"))
        assertTrue(CarrierPhoneNumber.isValidE164("+372 5123 4567"))
        assertTrue(CarrierPhoneNumber.isValidE164("+1-202-555-0123"))
        assertTrue(CarrierPhoneNumber.isValidE164("+1234567"))
        assertTrue(CarrierPhoneNumber.isValidE164("+123456789012345"))
    }

    @Test
    fun invalidNumbersAreRejected() {
        assertFalse(CarrierPhoneNumber.isValidE164("37251234567"))
        assertFalse(CarrierPhoneNumber.isValidE164("+01234567"))
        assertFalse(CarrierPhoneNumber.isValidE164("+123456"))
        assertFalse(CarrierPhoneNumber.isValidE164("+1234567890123456"))
        assertFalse(CarrierPhoneNumber.isValidE164("+372abc4567"))
        assertFalse(CarrierPhoneNumber.isValidE164("+"))
    }

    @Test
    fun emptyNumberOnlyValidAsClear() {
        assertFalse(CarrierPhoneNumber.isValidE164(""))
        assertTrue(CarrierPhoneNumber.isValidE164("", allowEmpty = true))
        assertTrue(CarrierPhoneNumber.isValidE164("  ", allowEmpty = true))
    }

    @Test
    fun stripNumberRemovesSeparators() {
        assertEquals("+37251234567", CarrierPhoneNumber.stripNumber("+372 5123-4567"))
    }
}
