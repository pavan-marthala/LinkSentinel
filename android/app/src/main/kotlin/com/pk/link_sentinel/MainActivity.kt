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
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val ROLE_CHANNEL = "com.pk.link_sentinel/browser_role"
        private const val INTERCEPTOR_CHANNEL = "com.pk.link_sentinel/interceptor"
        private const val INTERCEPTOR_EVENTS_CHANNEL = "com.pk.link_sentinel/interceptor_events"
        private const val REQUEST_CODE_ROLE_BROWSER = 4101
        private const val REQUEST_CODE_EXPORT_BACKUP = 4102
        private const val REQUEST_CODE_IMPORT_BACKUP = 4103
    }

    private var pendingRoleResult: MethodChannel.Result? = null
    private var pendingExportResult: MethodChannel.Result? = null
    private var pendingExportJson: String? = null
    private var pendingImportResult: MethodChannel.Result? = null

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
                    "openExternalUrl" -> {
                        val url = call.argument<String>("url") ?: ""
                        result.success(openInExternalBrowser(url))
                    }
                    "shareUrl" -> {
                        val url = call.argument<String>("url") ?: ""
                        TargetResolver.shareUrl(this, url)
                        result.success(true)
                    }
                    "exportBackupFile" -> {
                        val suggestedName = call.argument<String>("suggestedName")
                            ?: "linksentinel-backup.json"
                        val jsonContent = call.argument<String>("jsonContent") ?: "{}"
                        launchExportBackup(suggestedName, jsonContent, result)
                    }
                    "importBackupFile" -> {
                        launchImportBackup(result)
                    }
                    else -> result.notImplemented()
                }
            }

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, INTERCEPTOR_EVENTS_CHANNEL)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {}
                override fun onCancel(arguments: Any?) {}
            })
    }

    private fun openInExternalBrowser(url: String): Boolean {
        val browsers = TargetResolver.getAvailableTargets(this, url)
            .filter { it["isBrowser"] == true }
        val firstBrowser = browsers.firstOrNull()
        if (firstBrowser != null) {
            val pkg = firstBrowser["packageName"] as? String ?: ""
            val act = firstBrowser["activityName"] as? String
            if (pkg.isNotBlank()) {
                return TargetResolver.openInTarget(this, url, pkg, act)
            }
        }
        return false
    }

    @Suppress("DEPRECATION")
    private fun launchExportBackup(
        suggestedName: String,
        jsonContent: String,
        result: MethodChannel.Result
    ) {
        pendingExportResult?.success(false)
        pendingExportResult = result
        pendingExportJson = jsonContent
        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/json"
            putExtra(Intent.EXTRA_TITLE, suggestedName)
        }
        startActivityForResult(intent, REQUEST_CODE_EXPORT_BACKUP)
    }

    @Suppress("DEPRECATION")
    private fun launchImportBackup(result: MethodChannel.Result) {
        pendingImportResult?.success(null)
        pendingImportResult = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/json"
            putExtra(Intent.EXTRA_MIME_TYPES, arrayOf("application/json", "text/plain", "*/*"))
        }
        startActivityForResult(intent, REQUEST_CODE_IMPORT_BACKUP)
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
        when (requestCode) {
            REQUEST_CODE_ROLE_BROWSER -> {
                val granted = resultCode == Activity.RESULT_OK || isDefaultBrowser()
                pendingRoleResult?.success(granted)
                pendingRoleResult = null
            }
            REQUEST_CODE_EXPORT_BACKUP -> {
                val res = pendingExportResult
                val payload = pendingExportJson
                pendingExportResult = null
                pendingExportJson = null
                if (resultCode == Activity.RESULT_OK && data?.data != null && payload != null) {
                    val ok = runCatching {
                        contentResolver.openOutputStream(data.data!!)?.use { out ->
                            out.write(payload.toByteArray(Charsets.UTF_8))
                            out.flush()
                        }
                        true
                    }.getOrDefault(false)
                    res?.success(ok)
                } else {
                    res?.success(false)
                }
            }
            REQUEST_CODE_IMPORT_BACKUP -> {
                val res = pendingImportResult
                pendingImportResult = null
                if (resultCode == Activity.RESULT_OK && data?.data != null) {
                    val content = runCatching {
                        contentResolver.openInputStream(data.data!!)?.use { input ->
                            input.bufferedReader(Charsets.UTF_8).readText()
                        }
                    }.getOrNull()
                    res?.success(content)
                } else {
                    res?.success(null)
                }
            }
        }
    }
}
