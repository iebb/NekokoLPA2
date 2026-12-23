package proletarius.vowifi

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

/**
 * Keeps the SIP password encrypted with a key that never leaves this device's
 * Keystore. A copy restored from a backup elsewhere cannot be decrypted and
 * reads as missing.
 */
internal class VowifiSecrets(context: Context) {
    private val preferences =
        context.getSharedPreferences("proletarius.vowifi.secrets", Context.MODE_PRIVATE)

    fun load(name: String): String? {
        val stored = preferences.getString(name, null) ?: return null
        return try {
            val bytes = Base64.decode(stored, Base64.NO_WRAP)
            val cipher = Cipher.getInstance(TRANSFORMATION)
            cipher.init(Cipher.DECRYPT_MODE, key(), GCMParameterSpec(128, bytes, 0, IV_SIZE))
            cipher.updateAAD(name.toByteArray())
            String(cipher.doFinal(bytes, IV_SIZE, bytes.size - IV_SIZE))
        } catch (_: Exception) {
            null
        }
    }

    /** An empty value removes the entry. */
    fun save(name: String, value: String) {
        val editor = preferences.edit()
        if (value.isEmpty()) {
            editor.remove(name)
        } else {
            try {
                val cipher = Cipher.getInstance(TRANSFORMATION)
                cipher.init(Cipher.ENCRYPT_MODE, key())
                cipher.updateAAD(name.toByteArray())
                val sealed = cipher.iv + cipher.doFinal(value.toByteArray())
                editor.putString(name, Base64.encodeToString(sealed, Base64.NO_WRAP))
            } catch (_: Exception) {
                throw IllegalStateException(SAVE_FAILED)
            }
        }
        check(editor.commit()) { SAVE_FAILED }
    }

    private fun key(): SecretKey {
        val store = KeyStore.getInstance(PROVIDER).apply { load(null) }
        (store.getKey(ALIAS, null) as? SecretKey)?.let { return it }
        val generator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, PROVIDER)
        generator.init(
            KeyGenParameterSpec.Builder(
                ALIAS, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
            )
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setKeySize(256)
                .build()
        )
        return generator.generateKey()
    }

    private companion object {
        const val PROVIDER = "AndroidKeyStore"
        const val ALIAS = "proletarius.vowifi"
        const val TRANSFORMATION = "AES/GCM/NoPadding"
        const val IV_SIZE = 12
        const val SAVE_FAILED = "Could not save the SIP password"
    }
}
