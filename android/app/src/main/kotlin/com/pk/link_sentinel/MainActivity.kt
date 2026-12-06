package com.pk.link_sentinel

import android.app.Activity
import android.app.role.RoleManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val ROLE_CHANNEL = "com.pk.link_sentinel/browser_role"
        private const val INTERCEPTOR_CHANNEL = "com.pk.link_sentinel/interceptor"
        private const val REQUEST_CODE_ROLE_BROWSER = 4101
    }

    private var pendingRoleResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, ROLE_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isDefaultBrowser" -> result.success(isDefaultBrowser())
                    "requestDefaultBrowserRole" -> requestDefaultBrowserRole(result)
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, INTERCEPTOR_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getAvailableTargets" -> {
                        val url = call.argument<String>("url") ?: ""
                        result.success(TargetResolver.getAvailableTargets(this, url))
                    }
                    "openInTarget" -> {
                        val url = call.argument<String>("url") ?: ""
                        val pkg = call.argument<String>("packageName") ?: ""
                        val activity = call.argument<String>("activityName")
                        result.success(TargetResolver.openInTarget(this, url, pkg, activity))
                    }
                    "shareUrl" -> {
                        val url = call.argument<String>("url") ?: ""
                        TargetResolver.shareUrl(this, url)
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun isDefaultBrowser(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val roleManager = getSystemService(Context.ROLE_SERVICE) as? RoleManager
            if (roleManager != null && roleManager.isRoleAvailable(RoleManager.ROLE_BROWSER)) {
                return roleManager.isRoleHeld(RoleManager.ROLE_BROWSER)
            }
        }
        val intent = Intent(Intent.ACTION_VIEW, Uri.parse("https://example.com"))
        @Suppress("DEPRECATION")
        val resolved = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            packageManager.resolveActivity(
                intent,
                PackageManager.ResolveInfoFlags.of(PackageManager.MATCH_DEFAULT_ONLY.toLong())
            )
        } else {
            packageManager.resolveActivity(intent, PackageManager.MATCH_DEFAULT_ONLY)
        }
        return resolved?.activityInfo?.packageName == packageName
    }

    @Suppress("DEPRECATION")
    private fun requestDefaultBrowserRole(result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val roleManager = getSystemService(Context.ROLE_SERVICE) as? RoleManager
            if (roleManager != null && roleManager.isRoleAvailable(RoleManager.ROLE_BROWSER)) {
                if (roleManager.isRoleHeld(RoleManager.ROLE_BROWSER)) {
                    result.success(true)
                    return
                }
                pendingRoleResult?.error("CANCELLED", "Superseded by a new role request", null)
                pendingRoleResult = result
                val intent = roleManager.createRequestRoleIntent(RoleManager.ROLE_BROWSER)
                startActivityForResult(intent, REQUEST_CODE_ROLE_BROWSER)
                return
            }
        }
        val settingsIntent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS)
        } else {
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName"))
        }
        runCatching { startActivity(settingsIntent) }
        result.success(isDefaultBrowser())
    }

    @Suppress("DEPRECATION")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == REQUEST_CODE_ROLE_BROWSER) {
            val granted = resultCode == Activity.RESULT_OK || isDefaultBrowser()
            pendingRoleResult?.success(granted)
            pendingRoleResult = null
        }
    }
}
