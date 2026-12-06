import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';

/// Reusable animated container for inline per-tab settings.
/// Collapses to zero height when [expanded] is false and uses a distinct
/// aqua border so it stands out from standard content cards.
class TabSettingsCard extends StatelessWidget {
  const TabSettingsCard({
    super.key,
    required this.expanded,
    required this.child,
    this.borderColor,
  });

  final bool expanded;
  final Widget child;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: LogbookDurations.expandSize,
      curve: Curves.easeInOutCubic,
      alignment: Alignment.topCenter,
      child: expanded
          ? Padding(
              padding: const EdgeInsets.only(top: LogbookGaps.small),
              child: AnimatedOpacity(
                duration: LogbookDurations.expandFade,
                opacity: expanded ? 1.0 : 0.0,
                child: Container(
                  padding: LogbookInsets.card,
                  decoration: BoxDecoration(
                    color: LogbookColors.deepTeal,
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    border: Border.all(
                      color: borderColor ??
                          LogbookColors.aqua.withValues(alpha: 0.7),
                      width: 1.3,
                    ),
                  ),
                  child: child,
                ),
              ),
            )
          : const SizedBox(width: double.infinity, height: 0),
    );
  }
}

/// Shared state management for tabs with an inline [TabSettingsCard].
/// Handles toggling, auto-closing when switching away from the tab, and
/// closing when the active bottom-bar tab icon is tapped again.
mixin TabInlineSettingsMixin<T extends StatefulWidget> on State<T> {
  bool _showSettings = false;
  bool _wasTabActive = false;
  Listenable? _attachedCloseSignal;

  bool get showInlineSettings => _showSettings;

  bool get isTabActive;
  Listenable? get closeSettingsSignal;

  void toggleInlineSettings() {
    setState(() => _showSettings = !_showSettings);
  }

  void closeInlineSettings() {
    if (_showSettings) {
      setState(() => _showSettings = false);
    }
  }

  void _handleCloseSettingsSignal() {
    if (isTabActive && _showSettings && mounted) {
      setState(() => _showSettings = false);
    }
  }

  void _syncCloseSettingsListener() {
    final next = closeSettingsSignal;
    if (identical(_attachedCloseSignal, next)) return;
    _attachedCloseSignal?.removeListener(_handleCloseSettingsSignal);
    _attachedCloseSignal = next;
    _attachedCloseSignal?.addListener(_handleCloseSettingsSignal);
  }

  @override
  void initState() {
    super.initState();
    _wasTabActive = isTabActive;
    _syncCloseSettingsListener();
  }

  @override
  void didUpdateWidget(covariant T oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncCloseSettingsListener();
    if (_wasTabActive && !isTabActive && _showSettings) {
      _showSettings = false;
    }
    _wasTabActive = isTabActive;
  }

  @override
  void dispose() {
    _attachedCloseSignal?.removeListener(_handleCloseSettingsSignal);
    _attachedCloseSignal = null;
    super.dispose();
  }
}
