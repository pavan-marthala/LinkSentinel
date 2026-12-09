import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:link_sentinel/core/database/app_database.dart';
import 'package:link_sentinel/core/features/inspector/data/data_source/local_inspection_engine.dart';
import 'package:link_sentinel/core/features/inspector/data/data_source/platform_bridge.dart';
import 'package:link_sentinel/core/features/inspector/data/data_source/remote_inspection_source.dart';
import 'package:link_sentinel/core/features/inspector/data/model/inspection_models.dart';
import 'package:link_sentinel/core/features/inspector/data/repository/inspector_repository.dart';
import 'package:link_sentinel/core/features/inspector/presentation/logic/intercept_bloc.dart';
import 'package:link_sentinel/core/features/inspector/presentation/ui/intercept_screen.dart';
import 'package:link_sentinel/core/features/inspector/presentation/ui/widgets/url_inspection_sheet_content.dart';
import 'package:link_sentinel/core/features/vault/data/data_source/vault_local_data_source.dart';
import 'package:link_sentinel/core/features/vault/data/model/vault_models.dart';
import 'package:link_sentinel/core/features/vault/data/repository/vault_repository.dart';
import 'package:link_sentinel/core/features/vault/presentation/logic/home_bloc.dart';
import 'package:link_sentinel/core/features/vault/presentation/logic/vault_bloc.dart';
import 'package:link_sentinel/core/features/vault/presentation/ui/home_screen.dart';
import 'package:link_sentinel/core/security/secure_key_store.dart';
import 'package:link_sentinel/core/theme/app_theme.dart';
import 'package:link_sentinel/core/utils/neu_switch.dart';
import 'package:material_ui/material_ui.dart';

class FakePlatformBridge implements IPlatformBridge {
  FakePlatformBridge({this.initialUrl, this.defaultBrowser = false});

  final String? initialUrl;
  bool defaultBrowser;
  bool dismissed = false;
  String? openedUrl;
  HandoffTarget? openedTarget;
  List<HandoffTarget>? targetsOverride;
  final StreamController<String> _controller = StreamController<String>.broadcast();

  @override
  Future<void> dismissSheet() async => dismissed = true;

  @override
  Future<bool> exportBackupFile({
    required String suggestedName,
    required String jsonContent,
  }) async => true;

  @override
  Future<List<HandoffTarget>> getAvailableTargets(String url) async {
    return targetsOverride ??
        const [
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
  Future<String?> importBackupFile() async => null;

  @override
  Future<bool> isDefaultBrowser() async => defaultBrowser;

  @override
  Stream<String> get onNewUrl => _controller.stream;

  @override
  Future<bool> openExternalUrl(String url) async => true;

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

class _FakeSecureStorage extends FlutterSecureStorage {
  final Map<String, String> _map = {};

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => _map[key];

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (value == null) {
      _map.remove(key);
    } else {
      _map[key] = value;
    }
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    _map.remove(key);
  }
}

void main() {
  late AppDatabase db;
  late FakePlatformBridge bridge;
  late VaultRepository vaultRepo;
  late InspectorRepository inspectorRepo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    bridge = FakePlatformBridge(
      initialUrl: 'https://example.com/post?id=7&utm_source=telegram',
    );
    vaultRepo = VaultRepository(
      VaultLocalDataSource(db, SecureKeyStore.withStorage(_FakeSecureStorage())),
      bridge,
    );
    inspectorRepo = InspectorRepository(
      bridge,
      RemoteInspectionSource(),
      vaultRepo,
    );
  });

  tearDown(() async {
    await db.close();
  });

  testWidgets('InterceptScreen cleans URL, shows browser, and hands off', (
    tester,
  ) async {
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => InterceptBloc(inspectorRepo, vaultRepo)),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          home: const InterceptScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('https://example.com/post?id=7'), findsOneWidget);
    expect(find.textContaining('Cleaned (-1 trackers)'), findsOneWidget);
    expect(find.text('Open Firefox'), findsOneWidget);
    expect(find.byTooltip('Copy URL'), findsOneWidget);
    expect(find.byTooltip('Share URL'), findsOneWidget);

    await tester.tap(find.text('Open Firefox'));
    await tester.pumpAndSettle();

    expect(bridge.openedUrl, 'https://example.com/post?id=7');
    expect(bridge.openedTarget?.packageName, 'org.mozilla.firefox');
  });

  testWidgets(
    'UrlInspectionSheetContent switches primary CTA to preferred automation browser',
    (tester) async {
      const url = 'https://google.com/search?q=linksentinel';
      final parsed = UrlParser.parse(url);
      const diff = UrlDiffResult(originalUrl: url, cleanedUrl: url);
      final risk = RiskEvaluator.evaluate(parsed: parsed, diff: diff);
      final scrollController = ScrollController();
      final editController = TextEditingController(text: url);
      final focusNode = FocusNode();
      addTearDown(() {
        scrollController.dispose();
        editController.dispose();
        focusNode.dispose();
      });

      const chrome = HandoffTarget(
        label: 'Chrome Beta',
        packageName: 'com.android.chrome',
        activityName: 'com.google.android.apps.chrome.Main',
        isBrowser: true,
      );
      const samsung = HandoffTarget(
        label: 'Samsung Internet',
        packageName: 'com.sec.android.app.sbrowser',
        activityName: 'com.sec.android.app.sbrowser.SBrowserMainActivity',
        isBrowser: true,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          home: Scaffold(
            body: UrlInspectionSheetContent(
              scrollController: scrollController,
              activeUrl: url,
              originalUrl: url,
              parsed: parsed,
              diff: diff,
              risk: risk,
              useCleaned: true,
              editController: editController,
              urlFocusNode: focusNode,
              isInspectingNetwork: false,
              networkResult: null,
              matchedAutomation: DomainAutomation(
                id: 'pref-1',
                domain: 'google.com',
                action: AutomationAction.openTarget,
                targetPackage: 'com.sec.android.app.sbrowser',
                targetLabel: 'Samsung Internet',
                autoOpen: false,
                createdAt: DateTime(2026),
              ),
              targets: const [chrome, samsung],
              onToggleUseCleaned: (_) {},
              onApplyEditedUrl: (_) {},
              onRemoveQueryParam: (_) {},
              onInspectDestination: () {},
              onOpenTarget: (_) {},
              onShareUrl: () {},
              onDismiss: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Open Samsung Internet'), findsOneWidget);
      expect(find.text('Open Chrome Beta'), findsNothing);
    },
  );

  testWidgets('NeuSwitch toggles value on tap', (tester) async {
    var current = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        home: StatefulBuilder(
          builder: (context, setState) {
            return Scaffold(
              body: Center(
                child: NeuSwitch(
                  value: current,
                  onChanged: (v) => setState(() => current = v),
                ),
              ),
            );
          },
        ),
      ),
    );

    expect(current, isFalse);
    await tester.tap(find.byType(NeuSwitch));
    await tester.pumpAndSettle();
    expect(current, isTrue);
  });

  testWidgets('HomeScreen shows soft-UI sections, NeuSwitches, and attributions', (
    tester,
  ) async {
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => HomeBloc(vaultRepo)..add(const LoadHomeEvent()),
          ),
          BlocProvider(
            create: (_) =>
                VaultBloc(vaultRepo, inspectorRepo)..add(const LoadVaultEvent()),
          ),
          BlocProvider(create: (_) => InterceptBloc(inspectorRepo, vaultRepo)),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Not Set as Default Browser'), findsOneWidget);
    expect(find.text('Set as Default Browser'), findsOneWidget);
    expect(find.byType(NeuSwitch), findsNWidgets(3));

    await tester.scrollUntilVisible(
      find.text('RULES, AUTOMATIONS'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('RULES, AUTOMATIONS'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('RECENT INSPECTIONS'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('RECENT INSPECTIONS'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('About & Attributions'),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('About & Attributions'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Inspired by TrianguloY/URLCheck'), findsOneWidget);
  });
}
