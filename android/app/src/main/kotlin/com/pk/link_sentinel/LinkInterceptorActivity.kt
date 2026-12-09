package com.pk.link_sentinel

import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterActivityLaunchConfigs
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class LinkInterceptorActivity : FlutterActivity() {
    companion object {
        private const val METHOD_CHANNEL = "com.pk.link_sentinel/interceptor"
        private const val EVENT_CHANNEL = "com.pk.link_sentinel/interceptor_events"
    }

    private var initialUrl: String? = null
    private var eventSink: EventChannel.EventSink? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        initialUrl = extractUrl(intent)
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            window.addFlags(WindowManager.LayoutParams.FLAG_BLUR_BEHIND)
            window.attributes = window.attributes.apply {
                blurBehindRadius = 44
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val url = extractUrl(intent)
        initialUrl = url
        if (url != null) {
            eventSink?.success(url)
        }
    }

    override fun getBackgroundMode(): FlutterActivityLaunchConfigs.BackgroundMode {
        return FlutterActivityLaunchConfigs.BackgroundMode.transparent
    }

    override fun getInitialRoute(): String = "/intercept"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, METHOD_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getInitialUrl" -> result.success(initialUrl)
                    "getAvailableTargets" -> {
                        val url = call.argument<String>("url") ?: ""
                        result.success(TargetResolver.getAvailableTargets(this, url))
                    }
                    "openInTarget" -> {
                        val url = call.argument<String>("url") ?: ""
                        val pkg = call.argument<String>("packageName") ?: ""
                        val activity = call.argument<String>("activityName")
                        val launched = TargetResolver.openInTarget(this, url, pkg, activity)
                        result.success(launched)
                        if (launched) {
                            finish()
                        }
                    }
                    "shareUrl" -> {
                        val url = call.argument<String>("url") ?: ""
                        TargetResolver.shareUrl(this, url)
                        result.success(true)
                    }
                    "dismissSheet" -> {
                        result.success(true)
                        finish()
                    }
                    else -> result.notImplemented()
                }
            }

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                }
            })
    }

    private fun extractUrl(intent: Intent?): String? {
        if (intent == null) return null
        val direct = intent.dataString
        if (!direct.isNullOrBlank()) return direct
        val sharedText = intent.getStringExtra(Intent.EXTRA_TEXT) ?: return null
        val urlRegex = Regex("""https?://[^\s<>"']+""", RegexOption.IGNORE_CASE)
        return urlRegex.find(sharedText)?.value?.trimEnd('.', ',', ')', ';', '!')
    }
}
