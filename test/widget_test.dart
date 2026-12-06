import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:link_sentinel/core/inspection/url_cleaner.dart';
import 'package:link_sentinel/core/network/network_inspector.dart';
import 'package:link_sentinel/core/platform/android_bridge.dart';
import 'package:link_sentinel/core/settings/app_preferences.dart';
import 'package:link_sentinel/core/theme/app_theme.dart';
import 'package:link_sentinel/ui/home_screen.dart';
import 'package:link_sentinel/ui/intercept_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeAndroidBridge implements AndroidBridge {
  FakeAndroidBridge({this.initialUrl, this.defaultBrowser = false});

  final String? initialUrl;
  bool defaultBrowser;
  bool dismissed = false;
  String? openedUrl;
  HandoffTarget? openedTarget;
  final StreamController<String> _controller = StreamController<String>.broadcast();

  @override
  Future<void> dismissSheet() async {
    dismissed = true;
  }

  @override
  Future<List<HandoffTarget>> getAvailableTargets(String url) async {
    return const [
      HandoffTarget(
        label: 'Firefox',
        packageName: 'org.mozilla.firefox',
        activityName: 'org.mozilla.firefox.App',
        isBrowser: true,
      ),
    ];
  }

  @override
  Future<String?> getInitialUrl() async => initialUrl;

  @override
  Future<bool> isDefaultBrowser() async => defaultBrowser;

  @override
  Stream<String> get onNewUrl => _controller.stream;

  @override
  Future<bool> openInTarget(String url, HandoffTarget target) async {
    openedUrl = url;
    openedTarget = target;
    return true;
  }

  @override
  Future<bool> requestDefaultBrowserRole() async {
    defaultBrowser = true;
    return true;
  }

  @override
  Future<void> shareUrl(String url) async {}
}

void main() {
  late UrlCleaner cleaner;

  setUpAll(() {
    final clearUrls = File('assets/rulesets/clearurls.min.json')
        .readAsStringSync();
    final localRules = File('assets/rulesets/local_rules.json')
        .readAsStringSync();
    cleaner = UrlCleaner.fromJsonStrings(
      clearUrlsJson: clearUrls,
      localRulesJson: localRules,
    );
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('InterceptScreen cleans URL, shows browser, and hands off', (
    tester,
  ) async {
    final bridge = FakeAndroidBridge(
      initialUrl: 'https://example.com/post?id=7&utm_source=telegram',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        home: InterceptScreen(
          bridge: bridge,
          preferencesStore: AppPreferencesStore(),
          cleanerOverride: cleaner,
          networkInspectorOverride: NetworkInspector(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('https://example.com/post?id=7'), findsOneWidget);
    expect(find.textContaining('Cleaned (-1 trackers)'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Firefox'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Firefox'), findsOneWidget);
    await tester.tap(find.text('Firefox'));
    await tester.pumpAndSettle();

    expect(bridge.openedUrl, 'https://example.com/post?id=7');
    expect(bridge.openedTarget?.packageName, 'org.mozilla.firefox');
  });

  testWidgets('HomeScreen shows default browser banner and attributions', (
    tester,
  ) async {
    final bridge = FakeAndroidBridge(defaultBrowser: false);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        home: HomeScreen(
          bridge: bridge,
          preferencesStore: AppPreferencesStore(),
          cleanerOverride: cleaner,
          networkInspectorOverride: NetworkInspector(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Not Set as Default Browser'), findsOneWidget);
    expect(find.text('Set as Default Browser'), findsOneWidget);

    await tester.tap(find.byTooltip('About & Attributions'));
    await tester.pumpAndSettle();

    expect(find.textContaining('TrianguloY/URLCheck'), findsOneWidget);
  });
}
