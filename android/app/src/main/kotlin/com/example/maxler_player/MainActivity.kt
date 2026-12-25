package com.example.maxler_player

import android.content.Intent
import android.os.Bundle
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import com.example.maxler_player.external_media.ExternalMediaHandler

class MainActivity : AudioServiceActivity() {

    private val mediaHandler by lazy {
        ExternalMediaHandler(applicationContext) { picker ->
            startActivityForResult(picker, PICK_MEDIA_REQUEST)
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        if (savedInstanceState == null) {
            mediaHandler.acceptMedia(intent)
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)

        setIntent(intent)
        mediaHandler.acceptMedia(intent)
    }

    override fun configureFlutterEngine(
        flutterEngine: FlutterEngine
    ) {
        super.configureFlutterEngine(flutterEngine)

        mediaHandler.attach(
            flutterEngine.dartExecutor.binaryMessenger
        )
    }

    override fun cleanUpFlutterEngine(
        flutterEngine: FlutterEngine
    ) {
        mediaHandler.detach()

        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == PICK_MEDIA_REQUEST) {
            mediaHandler.onPickerResult(resultCode == RESULT_OK, data)
        }
    }

    private companion object {
        const val PICK_MEDIA_REQUEST = 7024
    }
}
