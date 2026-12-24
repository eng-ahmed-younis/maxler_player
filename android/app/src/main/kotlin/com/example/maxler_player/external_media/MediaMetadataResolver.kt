package com.example.maxler_player.external_media

import android.content.Context
import android.content.Intent
import android.provider.OpenableColumns

/**
 * [MediaMetadataResolver]
 *
 * Responsibilities:
 * • Resolves detailed metadata (display name, file size, MIME provider type, and raw URI string)
 *   from incoming external Android intents (e.g., user opening audio/video files from WhatsApp,
 *   Telegram, Chrome, or File Manager).
 *
 * • Queries Android's [contentResolver] using [OpenableColumns] when dealing with `content://` URIs
 *   to safely retrieve display names and byte sizes without requiring full file system permissions.
 *
 * • Formats the extracted metadata into a key-value Map payload ready to be delivered to Flutter.
 */
class MediaMetadataResolver(context: Context) {

    // Use applicationContext to prevent memory leaks tied to an Activity lifecycle
    private val contentResolver =
        context.applicationContext.contentResolver

    /**
     * Resolves metadata from an incoming Android [Intent].
     *
     * @param intent The incoming intent containing action view/send and data URI.
     * @return A map containing "uri", "type", "providerType", "name", and "size", or null if parsing fails.
     */
    fun resolve(intent: Intent): Map<String, Any?>? {

        // 1. Extract the target media URI using MediaIntentParser; exit early if invalid or missing
        val uri = MediaIntentParser.parse(intent)
            ?: return null

        var providerType: String? = null
        var name: String? = null
        var size: Long? = null

        // 2. Query content provider metadata when dealing with scoped content:// URIs
        if (uri.scheme == "content") {

            // Attempt to resolve the actual MIME type directly from the content provider (e.g., "video/mp4")
            try {
                providerType = contentResolver.getType(uri)
            } catch (_: RuntimeException) {
                // MIME type resolution is optional; ignore security or provider errors
            }

            // Query the content provider for the file's display name and byte size
            try {
                // Specify only the columns we need to optimize query performance
                val columns = arrayOf(
                    OpenableColumns.DISPLAY_NAME,
                    OpenableColumns.SIZE
                )

                // Execute the query and use `.use {}` to automatically close the Cursor and avoid leaks
                contentResolver.query(
                    uri,
                    columns,
                    null,
                    null,
                    null
                )?.use { cursor ->

                    // Move to the first row of the result set if available
                    if (cursor.moveToFirst()) {

                        // Find the column indices for display name and file size
                        val nameIndex = cursor.getColumnIndex(
                            OpenableColumns.DISPLAY_NAME
                        )

                        val sizeIndex = cursor.getColumnIndex(
                            OpenableColumns.SIZE
                        )

                        // Safely extract the file name if the column exists
                        if (nameIndex >= 0) {
                            name = cursor.getString(nameIndex)
                        }

                        // Safely extract the file size in bytes if the column exists and is not null
                        if (sizeIndex >= 0 &&
                            !cursor.isNull(sizeIndex)
                        ) {
                            size = cursor.getLong(sizeIndex)
                        }
                    }
                }

            } catch (_: RuntimeException) {
                // Metadata column querying is optional; ignore errors from restrictive providers
            }
        }

        // 3. Package all resolved metadata into a key-value map ready to be sent to Flutter
        return mapOf(
            "uri" to uri.toString(),
            "type" to intent.type,
            "providerType" to providerType,
            "name" to name,
            "size" to size
        )
    }
}
