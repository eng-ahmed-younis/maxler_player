package com.example.maxler_player.external_media

import android.content.Intent
import android.net.Uri

/**
 * [MediaIntentParser]
 *
 * Responsibilities:
 * • Safely parses incoming Android [Intent] actions (`ACTION_VIEW`, `ACTION_SEND`).
 * • Extracts target media [Uri] from intent data, clip data, or extra stream payloads.
 */
object MediaIntentParser {

    /**
     * Extracts the target media URI from an incoming [Intent].
     *
     * @param intent The incoming intent to parse.
     * @return The extracted media Uri, or null if the intent action is unsupported or data is missing.
     */
    @Suppress("DEPRECATION")
    fun parse(intent: Intent): Uri? = try {

        when (intent.action) {
            // Triggered when a user selects "Open with" on a media file from a file manager
            Intent.ACTION_VIEW -> intent.data

            // Triggered when a user shares a media file from another app (e.g., Gallery, Telegram)
            Intent.ACTION_SEND -> {
                // 1. Check EXTRA_STREAM (standard Android location for shared files)
                // 2. Fallback to clipData if EXTRA_STREAM is null (used by some modern apps)
                intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM)
                    ?: intent.clipData
                        ?.takeIf { it.itemCount > 0 }
                        ?.getItemAt(0)?.uri
            }

            // Return null if the app was launched normally or via an unsupported intent action
            else -> null
        }

    } catch (_: RuntimeException) {
        null
    }
}
