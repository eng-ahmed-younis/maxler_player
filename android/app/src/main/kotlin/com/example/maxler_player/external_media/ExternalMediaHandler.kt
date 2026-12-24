package com.example.maxler_player.external_media

import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.Looper
import io.flutter.FlutterInjector
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject

/**
 * [ExternalMediaHandler]
 *
 * Responsibilities:
 * • Bridges external Android media intents with the Flutter Dart engine via a [MethodChannel].
 * • Handles initial media payload caching when the app is launched cold before Flutter attaches.
 * • Signals `onMediaOpened` after storing an intent for Flutter to consume.
 */
class ExternalMediaHandler(private val context: Context) : MethodChannel.MethodCallHandler {

    private val resolver = MediaMetadataResolver(context)
    private val mainHandler = Handler(Looper.getMainLooper())

    /**
     * Lazily loads and parses the shared JSON configuration contract from the compiled APK assets.
     * Extracting this JSON file at runtime ensures a single source of truth across all platforms
     * (Android, iOS, and Dart) for MethodChannel names and method identifiers.
     */
    private val contract by lazy {
        val asset = FlutterInjector.instance().flutterLoader()
            .getLookupKeyForAsset("assets/config/external_media_channel.json")
        context.assets.open(asset).bufferedReader().use { JSONObject(it.readText()) }
    }

    private var channel: MethodChannel? = null
    private var pendingIntent: Intent? = null

    /**
     * Attaches the method channel handler to the Flutter engine's binary messenger.
     */
    fun attach(messenger: BinaryMessenger) {
        channel = MethodChannel(messenger, contract.getString("name")).apply {
            setMethodCallHandler(this@ExternalMediaHandler)
        }
    }

    /**
     * Detaches the method channel handler when the Flutter engine cleans up to prevent memory leaks.
     */
    fun detach() {
        channel?.setMethodCallHandler(null)
        channel = null
    }

    /**
     * Saves the intent even when the channel is attached before Dart is listening.
     */
    fun acceptMedia(intent: Intent) {
        // تخيّل إن Android عنده درج بيحط فيه الملف اللي اخترته:
        //- onMediaOpened هو الجرس 🔔. Android بيقول لـFlutter: «حطّيت ملف في الدرج».
        //- getInitialMedia هو فتح الدرج. Flutter بيقول لـAndroid: «هاتلي الملف اللي حطّيته».
        if (MediaIntentParser.parse(intent) == null) return
        pendingIntent = intent
        channel?.invokeMethod(contract.getString("onMediaOpened"), null)
    }

    // Think of MethodChannel like a two-way phone call between Flutter (Dart) and Android (Kotlin):
    // • Kotlin to Dart: When Kotlin wants to talk to Dart, Kotlin uses channel.invokeMethod(...).
    // • Dart to Kotlin: When Dart wants to ask Kotlin for something, Dart uses channel.invokeMethod(...).
    // onMethodCall is the listener in Kotlin that hears this request
    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        // 1. call: MethodCall (The Request):
        // • Contains the name of the function Dart is calling (call.method) and any arguments Dart sent along.
        // 2. result: MethodChannel.Result (The Reply):
        // • The callback object Kotlin uses to send an answer back to Dart (using result.success(...) or result.error(...)).

        // 3. when (call.method):
        // • Checks which function Dart asked for:
        // • "getInitialMedia": Dart asks for a pending file on startup and after onMediaOpened.
        // • Clear the stored intent when taking it so a rebuild can't open the same file twice.
        // • Return null if no new media is waiting.
        // • else -> result.notImplemented(): Tells Dart that no handler exists for any unknown method name.
        when (call.method) {
            contract.getString("getInitialMedia") -> {
                val intent = pendingIntent
                pendingIntent = null
                if (intent == null) {
                    result.success(null)
                    return
                }
                // A content provider can block while looking up metadata.
                Thread {
                    val payload = resolver.resolve(intent)
                    mainHandler.post { result.success(payload) }
                }.start()
            }
            else -> result.notImplemented()
        }
    }

}
