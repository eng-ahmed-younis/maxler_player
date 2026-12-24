package com.example.maxler_player

import android.content.Intent
import android.os.Bundle
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import com.example.maxler_player.external_media.ExternalMediaHandler

class MainActivity : AudioServiceActivity() {

    private val mediaHandler by lazy {
        ExternalMediaHandler(applicationContext)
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
}
