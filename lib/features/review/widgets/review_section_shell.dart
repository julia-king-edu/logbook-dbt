import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';

class ReviewSectionCard extends StatelessWidget {
  const ReviewSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.icon = Icons.analytics_outlined,
    this.initiallyExpanded = true,
  });

  final String title;
  final Widget child;
  final IconData icon;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: LogbookColors.deepTeal,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        side: BorderSide(color: LogbookColors.panelLight),
      ),
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        initiallyExpanded: initiallyExpanded,
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        expandedAlignment: Alignment.centerLeft,
        tilePadding: LogbookInsets.sectionHeader,
        childrenPadding: LogbookInsets.sectionBody,
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textLarge,
          ),
        ),
        leading: Icon(icon, color: LogbookColors.aqua),
        children: [child],
      ),
    );
  }
}

class ReviewReadOnlyBoxedField extends StatelessWidget {
  const ReviewReadOnlyBoxedField({
    super.key,
    required this.raw,
    this.emptyFallback,
    this.fontSize = LogbookFontSizes.textMedium,
  });

  final String raw;
  final String? emptyFallback;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final trimmed = raw.trim();
    final fallback = emptyFallback ?? AppLocalizations.of(context).notRecorded;
    return TextFormField(
      key: ValueKey('review_ro_${trimmed.hashCode}_${fallback}_$fontSize'),
      initialValue: trimmed.isNotEmpty ? trimmed : fallback,
      readOnly: true,
      enabled: false,
      minLines: 1,
      maxLines: null,
      style: TextStyle(
        fontSize: fontSize,
        height: 1.35,
        color: trimmed.isNotEmpty
            ? Theme.of(context).colorScheme.onSurface
            : LogbookColors.muted,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        filled: true,
        fillColor: LogbookColors.neverEditableFieldFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(LogbookRadii.medium),
          borderSide: BorderSide(color: LogbookColors.panelLight),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(LogbookRadii.medium),
          borderSide: BorderSide(color: LogbookColors.panelLight),
        ),
      ),
    );
  }
}
