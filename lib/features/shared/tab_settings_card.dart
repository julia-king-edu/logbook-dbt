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
