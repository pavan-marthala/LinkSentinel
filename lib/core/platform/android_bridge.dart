import 'dart:async';

import 'package:flutter/services.dart';

class HandoffTarget {
  const HandoffTarget({
    required this.label,
    required this.packageName,
    required this.activityName,
    required this.isBrowser,
    this.iconBytes,
  });

  final String label;
  final String packageName;
  final String activityName;
  final bool isBrowser;
  final Uint8List? iconBytes;

  factory HandoffTarget.fromMap(Map<dynamic, dynamic> map) {
    final rawIcon = map['iconBytes'];
    return HandoffTarget(
      label: (map['label'] as String?) ?? '',
      packageName: (map['packageName'] as String?) ?? '',
      activityName: (map['activityName'] as String?) ?? '',
      isBrowser: (map['isBrowser'] as bool?) ?? true,
      iconBytes: rawIcon is Uint8List ? rawIcon : null,
    );
  }
}

abstract class AndroidBridge {
  Future<String?> getInitialUrl();
  Stream<String> get onNewUrl;
  Future<List<HandoffTarget>> getAvailableTargets(String url);
  Future<bool> openInTarget(String url, HandoffTarget target);
  Future<void> shareUrl(String url);
  Future<void> dismissSheet();
  Future<bool> isDefaultBrowser();
  Future<bool> requestDefaultBrowserRole();
}

class MethodChannelAndroidBridge implements AndroidBridge {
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
}
