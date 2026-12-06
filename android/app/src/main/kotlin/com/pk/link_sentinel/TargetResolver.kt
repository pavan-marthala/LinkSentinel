package com.pk.link_sentinel

import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ResolveInfo
import android.net.Uri
import android.os.Build

internal object TargetResolver {
    fun getAvailableTargets(context: Context, urlString: String): List<Map<String, Any>> {
        val pm = context.packageManager
        val selfPackage = context.packageName

        val genericBrowserIntent = Intent(Intent.ACTION_VIEW, Uri.parse("https://example.com")).apply {
            addCategory(Intent.CATEGORY_BROWSABLE)
        }
        val browserResolveInfos = queryActivities(pm, genericBrowserIntent)
        val browserPackages = browserResolveInfos.map { it.activityInfo.packageName }.toSet()

        val specificUri = runCatching { Uri.parse(urlString) }.getOrNull()
        val specificInfos = if (specificUri != null && (specificUri.scheme == "http" || specificUri.scheme == "https")) {
            val specificIntent = Intent(Intent.ACTION_VIEW, specificUri).apply {
                addCategory(Intent.CATEGORY_BROWSABLE)
            }
            queryActivities(pm, specificIntent)
        } else {
            emptyList()
        }

        val seen = linkedMapOf<String, Map<String, Any>>()

        fun addInfo(info: ResolveInfo, isBrowser: Boolean) {
            val pkg = info.activityInfo.packageName
            if (pkg == selfPackage) return
            val key = "$pkg/${info.activityInfo.name}"
            if (seen.containsKey(key)) return
            val label = info.loadLabel(pm).toString().ifBlank { pkg }
            seen[key] = mapOf(
                "label" to label,
                "packageName" to pkg,
                "activityName" to info.activityInfo.name,
                "isBrowser" to isBrowser
            )
        }

        for (info in specificInfos) {
            val pkg = info.activityInfo.packageName
            if (!browserPackages.contains(pkg)) {
                addInfo(info, isBrowser = false)
            }
        }
        for (info in browserResolveInfos) {
            addInfo(info, isBrowser = true)
        }

        return seen.values.toList()
    }

    fun openInTarget(context: Context, urlString: String, packageName: String, activityName: String?): Boolean {
        if (packageName == context.packageName) return false
        val uri = runCatching { Uri.parse(urlString) }.getOrNull() ?: return false
        val intent = Intent(Intent.ACTION_VIEW, uri).apply {
            addCategory(Intent.CATEGORY_BROWSABLE)
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            if (!activityName.isNullOrBlank()) {
                setClassName(packageName, activityName)
            } else {
                setPackage(packageName)
            }
        }
        return runCatching {
            context.startActivity(intent)
            true
        }.getOrDefault(false)
    }

    fun shareUrl(context: Context, urlString: String) {
        val sendIntent = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, urlString)
        }
        val chooser = Intent.createChooser(sendIntent, "Share URL").apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        context.startActivity(chooser)
    }

    @Suppress("DEPRECATION")
    private fun queryActivities(pm: PackageManager, intent: Intent): List<ResolveInfo> {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            pm.queryIntentActivities(
                intent,
                PackageManager.ResolveInfoFlags.of(PackageManager.MATCH_ALL.toLong())
            )
        } else {
            pm.queryIntentActivities(intent, PackageManager.MATCH_ALL)
        }
    }
}
