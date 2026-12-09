import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_theme.dart';
import '../../../../utils/state_status.dart';
import '../logic/intercept_bloc.dart';
import 'widgets/url_inspection_sheet_content.dart';

class InterceptScreen extends StatefulWidget {
  const InterceptScreen({
    super.key,
    this.initialUrlOverride,
    this.onDismissOverride,
  });

  final String? initialUrlOverride;
  final VoidCallback? onDismissOverride;

  @override
  State<InterceptScreen> createState() => _InterceptScreenState();
}

class _InterceptScreenState extends State<InterceptScreen> {
  final TextEditingController _editController = TextEditingController();
  final FocusNode _urlFocusNode = FocusNode();
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();

  double _sheetPadding = 18;

  void _onSheetSizeChanged() {
    if (!_sheetController.isAttached) return;

    final size = _sheetController.size;

    final newPadding = size > 0.64 ? 0.0 : 18.0;

    if (_sheetPadding != newPadding) {
      setState(() {
        _sheetPadding = newPadding;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _sheetController.addListener(_onSheetSizeChanged);
    final bloc = context.read<InterceptBloc>();
    if (bloc.state.activeUrl.isNotEmpty) {
      _editController.text = bloc.state.activeUrl;
    }
    bloc.add(
      InitializeInterceptEvent(initialUrlOverride: widget.initialUrlOverride),
    );

    _urlFocusNode.addListener(() {
      if (!_urlFocusNode.hasFocus) {
        final text = _editController.text.trim();
        if (text.isNotEmpty && text != bloc.state.activeUrl) {
          bloc.add(ApplyEditedUrlEvent(text));
        }
      }
    });
  }

  void _dismiss() {
    if (widget.onDismissOverride != null) {
      widget.onDismissOverride!();
    } else {
      context.read<InterceptBloc>().add(const DismissSheetEvent());
    }
  }

  @override
  void dispose() {
    _sheetController
      ..removeListener(_onSheetSizeChanged)
      ..dispose();
    _urlFocusNode.dispose();
    _editController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final bloc = context.read<InterceptBloc>();

    return BlocConsumer<InterceptBloc, InterceptState>(
      listenWhen: (prev, curr) =>
          prev.activeUrl != curr.activeUrl || prev.status != curr.status,
      listener: (context, state) {
        if (state.status == StateStatus.loaded &&
            !_urlFocusNode.hasFocus &&
            _editController.text != state.activeUrl) {
          _editController.text = state.activeUrl;
        }
      },
      builder: (context, state) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _dismiss();
          },
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Stack(
              children: [
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _dismiss,
                  ),
                ),
                DraggableScrollableSheet(
                  initialChildSize: 0.54,
                  minChildSize: 0.35,
                  controller: _sheetController,
                  maxChildSize: 0.94,
                  builder: (context, scrollController) {
                    return AnimatedPadding(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      padding: EdgeInsets.all(_sheetPadding),
                      child: Material(
                        color: colors.surfaceLight,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24),
                          bottom: _sheetPadding == 0
                              ? .zero
                              : Radius.circular(24),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child:
                            state.status == StateStatus.initial ||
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
                                editController: _editController,
                                urlFocusNode: _urlFocusNode,
                                isInspectingNetwork: state.isInspectingNetwork,
                                networkResult: state.networkResult,
                                isScanningVirusTotal:
                                    state.isScanningVirusTotal,
                                virusTotalResult: state.virusTotalResult,
                                hasVirusTotalKey: state.hasVirusTotalKey,
                                matchedAutomation: state.matchedAutomation,
                                targets: state.targets,
                                onToggleUseCleaned: (cleaned) =>
                                    bloc.add(ToggleUseCleanedEvent(cleaned)),
                                onApplyEditedUrl: (value) {
                                  _urlFocusNode.unfocus();
                                  bloc.add(ApplyEditedUrlEvent(value.trim()));
                                },
                                onRemoveQueryParam: (idx) =>
                                    bloc.add(RemoveQueryParamEvent(idx)),
                                onInspectDestination: () =>
                                    bloc.add(const InspectDestinationEvent()),
                                onScanVirusTotal: () =>
                                    bloc.add(const ScanVirusTotalEvent()),
                                onQuickBlockDomain: () =>
                                    bloc.add(const QuickBlockDomainEvent()),
                                onQuickAlwaysOpenIn: (target) =>
                                    bloc.add(QuickAlwaysOpenInEvent(target)),
                                onOpenTarget: (target) {
                                  bloc.add(OpenTargetEvent(target));
                                  if (widget.onDismissOverride != null) {
                                    widget.onDismissOverride!();
                                  }
                                },
                                onShareUrl: () =>
                                    bloc.add(const ShareActiveUrlEvent()),
                                onDismiss: _dismiss,
                              ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
