import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../core/DI/injection.dart';
import '../core/features/interceptor/presentation/logic/intercept_bloc.dart';
import '../core/inspection/url_cleaner.dart';
import '../core/network/network_inspector.dart';
import '../core/platform/android_bridge.dart';
import '../core/settings/app_preferences.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/state_status.dart';
import 'widgets/url_inspection_sheet_content.dart';

class InterceptScreen extends StatefulWidget {
  const InterceptScreen({
    super.key,
    this.bridge,
    this.preferencesStore,
    this.initialUrlOverride,
    this.cleanerOverride,
    this.networkInspectorOverride,
  });

  final AndroidBridge? bridge;
  final AppPreferencesStore? preferencesStore;
  final String? initialUrlOverride;
  final UrlCleaner? cleanerOverride;
  final NetworkInspector? networkInspectorOverride;

  @override
  State<InterceptScreen> createState() => _InterceptScreenState();
}

class _InterceptScreenState extends State<InterceptScreen> {
  final TextEditingController _editController = TextEditingController();
  late final InterceptBloc _bloc;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _bloc = InterceptBloc(
      bridge: widget.bridge ?? getIt<AndroidBridge>(),
      preferencesStore:
          widget.preferencesStore ?? getIt<AppPreferencesStore>(),
      networkInspector:
          widget.networkInspectorOverride ?? getIt<NetworkInspector>(),
      cleanerOverride: widget.cleanerOverride,
    )..add(
        InitializeInterceptEvent(
          initialUrlOverride: widget.initialUrlOverride,
        ),
      );
  }

  @override
  void dispose() {
    _bloc.close();
    _editController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocProvider.value(
      value: _bloc,
      child: BlocConsumer<InterceptBloc, InterceptState>(
        listenWhen: (prev, curr) => prev.activeUrl != curr.activeUrl,
        listener: (context, state) {
          if (!_isEditing) {
            _editController.text = state.activeUrl;
          }
        },
        builder: (context, state) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) {
                _bloc.add(const DismissSheetEvent());
              }
            },
            child: Scaffold(
              backgroundColor: Colors.black54,
              body: Stack(
                children: [
                  Positioned.fill(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _bloc.add(const DismissSheetEvent()),
                    ),
                  ),
                  DraggableScrollableSheet(
                    initialChildSize: 0.62,
                    minChildSize: 0.35,
                    maxChildSize: 0.94,
                    builder: (context, scrollController) {
                      return Material(
                        color: colors.surfaceLight,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: state.status == StateStatus.initial ||
                                state.status == StateStatus.loading
                            ? const Center(child: CircularProgressIndicator())
                            : UrlInspectionSheetContent(
                                scrollController: scrollController,
                                activeUrl: state.activeUrl,
                                originalUrl: state.originalUrl,
                                parsed: state.parsed,
                                diff: state.diff,
                                risk: state.risk,
                                useCleaned: state.useCleaned,
                                isEditing: _isEditing,
                                editController: _editController,
                                isInspectingNetwork: state.isInspectingNetwork,
                                networkResult: state.networkResult,
                                targets: state.targets,
                                onToggleUseCleaned: (cleaned) => _bloc.add(
                                  ToggleUseCleanedEvent(cleaned),
                                ),
                                onToggleEdit: () {
                                  setState(() {
                                    _isEditing = !_isEditing;
                                    if (_isEditing) {
                                      _editController.text = state.activeUrl;
                                    } else {
                                      _bloc.add(
                                        ApplyEditedUrlEvent(
                                          _editController.text,
                                        ),
                                      );
                                    }
                                  });
                                },
                                onApplyEditedUrl: (value) {
                                  setState(() => _isEditing = false);
                                  _bloc.add(ApplyEditedUrlEvent(value));
                                },
                                onRemoveQueryParam: (idx) =>
                                    _bloc.add(RemoveQueryParamEvent(idx)),
                                onInspectDestination: () =>
                                    _bloc.add(const InspectDestinationEvent()),
                                onOpenTarget: (target) =>
                                    _bloc.add(OpenTargetEvent(target)),
                                onShareUrl: () =>
                                    _bloc.add(const ShareActiveUrlEvent()),
                                onDismiss: () =>
                                    _bloc.add(const DismissSheetEvent()),
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
