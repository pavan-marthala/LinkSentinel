import 'dart:async';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../model/inspection_models.dart';

/// Platform-channel abstraction for native Android link interception,
/// browser discovery/handoff, default-browser role, and SAF file backup.
abstract class IPlatformBridge {
  Future<String?> getInitialUrl();
  Stream<String> get onNewUrl;
  Future<List<HandoffTarget>> getAvailableTargets(String url);
  Future<bool> openInTarget(String url, HandoffTarget target);
  Future<bool> openExternalUrl(String url);
  Future<void> shareUrl(String url);
  Future<void> dismissSheet();
  Future<bool> isDefaultBrowser();
  Future<bool> requestDefaultBrowserRole();
  Future<bool> exportBackupFile({
    required String suggestedName,
    required String jsonContent,
  });
  Future<String?> importBackupFile();
}

@LazySingleton(as: IPlatformBridge)
class MethodChannelPlatformBridge implements IPlatformBridge {
  static const MethodChannel _interceptor = MethodChannel(
    'com.pk.link_sentinel/interceptor',
  );
  static const EventChannel _interceptorEvents = EventChannel(
    'com.pk.link_sentinel/interceptor_events',
  );
  static const MethodChannel _browserRole = MethodChannel(
    'com.pk.link_sentinel/browser_role',
  );

  @override
  Future<String?> getInitialUrl() async {
    return _interceptor.invokeMethod<String>('getInitialUrl');
  }

  @override
  Stream<String> get onNewUrl {
    return _interceptorEvents
        .receiveBroadcastStream()
        .where((event) => event is String)
        .cast<String>();
  }

  @override
  Future<List<HandoffTarget>> getAvailableTargets(String url) async {
    final raw = await _interceptor.invokeMethod<List<dynamic>>(
      'getAvailableTargets',
      {'url': url},
    );
    if (raw == null) return const [];
    return raw
        .whereType<Map<dynamic, dynamic>>()
        .map(HandoffTarget.fromMap)
        .toList();
  }

  @override
  Future<bool> openInTarget(String url, HandoffTarget target) async {
    final result = await _interceptor.invokeMethod<bool>('openInTarget', {
      'url': url,
      'packageName': target.packageName,
      'activityName': target.activityName,
    });
    return result ?? false;
  }

  @override
  Future<bool> openExternalUrl(String url) async {
    final result = await _interceptor.invokeMethod<bool>('openExternalUrl', {
      'url': url,
    });
    return result ?? false;
  }

  @override
  Future<void> shareUrl(String url) async {
    await _interceptor.invokeMethod<void>('shareUrl', {'url': url});
  }

  @override
  Future<void> dismissSheet() async {
    await _interceptor.invokeMethod<void>('dismissSheet');
  }

  @override
  Future<bool> isDefaultBrowser() async {
    final result = await _browserRole.invokeMethod<bool>('isDefaultBrowser');
    return result ?? false;
  }

  @override
  Future<bool> requestDefaultBrowserRole() async {
    final result = await _browserRole.invokeMethod<bool>(
      'requestDefaultBrowserRole',
    );
    return result ?? false;
  }

  @override
  Future<bool> exportBackupFile({
    required String suggestedName,
    required String jsonContent,
  }) async {
    final result = await _interceptor.invokeMethod<bool>('exportBackupFile', {
      'suggestedName': suggestedName,
      'jsonContent': jsonContent,
    });
    return result ?? false;
  }

  @override
  Future<String?> importBackupFile() async {
    return _interceptor.invokeMethod<String>('importBackupFile');
  }
}
