import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../core/DI/injection.dart';
import '../core/features/home/presentation/logic/home_bloc.dart';
import '../core/inspection/url_cleaner.dart';
import '../core/network/network_inspector.dart';
import '../core/platform/android_bridge.dart';
import '../core/settings/app_preferences.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/app_button.dart';
import '../core/utils/app_text_field.dart';
import '../core/utils/dimens.dart';
import 'intercept_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.bridge,
    this.preferencesStore,
    this.cleanerOverride,
    this.networkInspectorOverride,
  });

  final AndroidBridge? bridge;
  final AppPreferencesStore? preferencesStore;
  final UrlCleaner? cleanerOverride;
  final NetworkInspector? networkInspectorOverride;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final TextEditingController _pasteController = TextEditingController();
  late final HomeBloc _bloc;
  late final AndroidBridge _bridge;
  late final AppPreferencesStore _preferencesStore;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bridge = widget.bridge ?? getIt<AndroidBridge>();
    _preferencesStore =
        widget.preferencesStore ?? getIt<AppPreferencesStore>();
    _bloc = HomeBloc(
      bridge: _bridge,
      preferencesStore: _preferencesStore,
    )..add(const LoadHomeEvent());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _bloc.add(const RefreshDefaultBrowserEvent());
    }
  }

  void _inspectManualUrl() {
    final url = _pasteController.text.trim();
    if (url.isEmpty) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => SizedBox(
        height: MediaQuery.of(ctx).size.height,
        child: InterceptScreen(
          bridge: _InAppModalBridge(
            delegate: _bridge,
            onDismiss: () => Navigator.of(ctx).pop(),
          ),
          preferencesStore: _preferencesStore,
          initialUrlOverride: url,
          cleanerOverride: widget.cleanerOverride,
          networkInspectorOverride: widget.networkInspectorOverride,
        ),
      ),
    );
  }

  void _showAttributions() {
    final typography = context.appTypography;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('About & Attributions'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'LinkSentinel — Know before you open.',
                style: typography.titleSmall,
              ),
              const SizedBox(height: 6),
              Text(
                'Licensed under the MIT License.',
                style: typography.bodyMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Functional Reference & Inspiration',
                style: typography.titleSmall,
              ),
              Text(
                'Inspired by TrianguloY/URLCheck (CC BY 4.0)\n'
                'https://github.com/TrianguloY/URLCheck',
                style: typography.bodySmall,
              ),
              const SizedBox(height: 12),
              Text('Bundled Offline Rulesets', style: typography.titleSmall),
              Text(
                'ClearURLs ruleset schema (LGPL-3.0) for tracking parameter removal, '
                'plus local shortener/tracker pattern lists.',
                style: typography.bodySmall,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _bloc.close();
    _pasteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return BlocProvider.value(
      value: _bloc,
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('LinkSentinel'),
              actions: [
                IconButton(
                  tooltip: 'About & Attributions',
                  onPressed: _showAttributions,
                  icon: const Icon(Icons.info_outline),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(Dimens.largePadding),
              children: [
                _buildDefaultBrowserBanner(context, state.isDefaultBrowser),
                const SizedBox(height: Dimens.largePadding),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(Dimens.largePadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Inspect a URL', style: typography.titleMedium),
                        const SizedBox(height: Dimens.padding),
                        AppTextField(
                          controller: _pasteController,
                          hintText: 'https://example.com/?utm_source=...',
                          keyboardType: TextInputType.url,
                          onSubmitted: (_) => _inspectManualUrl(),
                        ),
                        const SizedBox(height: Dimens.mediumPadding),
                        Align(
                          alignment: Alignment.centerRight,
                          child: AppButton(
                            text: 'Inspect',
                            color: colors.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            borderRadius: 16,
                            icon: Icon(
                              Icons.search,
                              size: 18,
                              color: colors.white,
                            ),
                            onPressed: _inspectManualUrl,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: Dimens.largePadding),
                Text(
                  'Privacy & Inspection Settings',
                  style: typography.titleSmall,
                ),
                const SizedBox(height: Dimens.padding),
                SwitchListTile(
                  title: Text(
                    'Strip tracking parameters (ClearURLs)',
                    style: typography.titleSmall,
                  ),
                  subtitle: Text(
                    'Automatically highlight and remove known tracking params locally.',
                    style: typography.bodySmall,
                  ),
                  value: state.preferences.applyClearUrls,
                  onChanged: (v) => _bloc.add(ToggleClearUrlsEvent(v)),
                ),
                SwitchListTile(
                  title: Text(
                    'Auto-unshorten known shorteners',
                    style: typography.titleSmall,
                  ),
                  subtitle: Text(
                    'When enabled, automatically resolves shortener domains (bit.ly, t.co) on-device.',
                    style: typography.bodySmall,
                  ),
                  value: state.preferences.autoUnshortenShorteners,
                  onChanged: (v) => _bloc.add(ToggleAutoUnshortenEvent(v)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDefaultBrowserBanner(
    BuildContext context,
    bool isDefaultBrowser,
  ) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return Card(
      color: isDefaultBrowser
          ? colors.success.withValues(alpha: 0.12)
          : colors.surfaceDark,
      child: Padding(
        padding: const EdgeInsets.all(Dimens.largePadding),
        child: Row(
          children: [
            Icon(
              isDefaultBrowser ? Icons.shield_outlined : Icons.info_outline,
              size: 32,
              color: isDefaultBrowser ? colors.success : colors.primary,
            ),
            const SizedBox(width: Dimens.mediumPadding),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isDefaultBrowser
                        ? 'Default Browser Active'
                        : 'Not Set as Default Browser',
                    style: typography.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isDefaultBrowser
                        ? 'Links tapped in other apps will open in LinkSentinel first.'
                        : 'Set LinkSentinel as your default browser to inspect links before opening them.',
                    style: typography.bodySmall,
                  ),
                  if (!isDefaultBrowser) ...[
                    const SizedBox(height: Dimens.mediumPadding),
                    AppButton(
                      text: 'Set as Default Browser',
                      color: colors.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      borderRadius: 14,
                      textStyle: typography.button,
                      onPressed: () =>
                          _bloc.add(const RequestDefaultBrowserEvent()),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InAppModalBridge implements AndroidBridge {
  _InAppModalBridge({required this.delegate, required this.onDismiss});

  final AndroidBridge delegate;
  final VoidCallback onDismiss;

  @override
  Future<void> dismissSheet() async => onDismiss();

  @override
  Future<List<HandoffTarget>> getAvailableTargets(String url) =>
      delegate.getAvailableTargets(url);

  @override
  Future<String?> getInitialUrl() async => null;

  @override
  Future<bool> isDefaultBrowser() => delegate.isDefaultBrowser();

  @override
  Stream<String> get onNewUrl => const Stream.empty();

  @override
  Future<bool> openInTarget(String url, HandoffTarget target) async {
    final launched = await delegate.openInTarget(url, target);
    if (launched) onDismiss();
    return launched;
  }

  @override
  Future<bool> requestDefaultBrowserRole() =>
      delegate.requestDefaultBrowserRole();

  @override
  Future<void> shareUrl(String url) => delegate.shareUrl(url);
}
