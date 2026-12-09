import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/database/logbook_database.dart';
import '../../../core/models/daily_log.dart';
import '../../../core/models/dissociation_entry.dart';
import '../../../l10n/app_localizations.dart';
import '../../chain_analysis/unified_crisis_analysis_sheet.dart';
import '../../shared/goal_status_widgets.dart';

/// Displays an actionable button and optional analysis summary for a logged
/// dissociation episode on the Curve screen.
class DissociationPointCard extends StatelessWidget {
  const DissociationPointCard({
    super.key,
    required this.entry,
    required this.hourLabel,
    required this.dayStartHour,
    required this.isLocked,
    required this.database,
    required this.onReload,
    required this.crisisKey,
    required this.tension,
    this.enableDissociationChoice = true,
  });

  final DissociationEntry entry;
  final String hourLabel;
  final int dayStartHour;
  final bool isLocked;
  final LogbookDatabase database;
  final VoidCallback onReload;
  final String crisisKey;
  final int tension;
  final bool enableDissociationChoice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasSummary = entry.symptoms.trim().isNotEmpty ||
        entry.triggers.trim().isNotEmpty ||
        entry.vulnerability.trim().isNotEmpty ||
        entry.earlyWarnings.trim().isNotEmpty ||
        entry.skillsTried.trim().isNotEmpty ||
        entry.consequences.trim().isNotEmpty;

    Future<void> openSheet() async {
      await showUnifiedCrisisAnalysisSheet(
        context,
        database: database,
        crisisKey: crisisKey,
        dayKey: entry.dayKey,
        hour: entry.hour,
        tension: tension,
        occurredAt: entry.occurredAt,
        hourLabel: hourLabel,
        dayStartHour: dayStartHour,
        enableDissociationChoice: enableDissociationChoice,
        initialCategory: CrisisAnalysisCategory.dissociation,
      );
      onReload();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: LogbookPaddings.padSmall),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          wrapLockedOpacity(
            enabled: isLocked,
            child: OutlinedButton.icon(
              onPressed: isLocked ? null : openSheet,
              icon: Icon(
                Icons.blur_on_rounded,
                color: LogbookColors.amber,
              ),
              label: Text(
                entry.hasAnalysis
                    ? l10n.editDissociationAt(hourLabel)
                    : l10n.analyzeDissociationAt(hourLabel),
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
          ),
          if (hasSummary) ...[
            const SizedBox(height: LogbookGaps.tiny),
            InkWell(
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              onTap: isLocked ? null : openSheet,
              child: Container(
                padding: LogbookInsets.cardTight,
                decoration: BoxDecoration(
                  color: LogbookColors.panel,
                  borderRadius: BorderRadius.circular(LogbookRadii.card),
                  border: Border.all(
                    color: LogbookColors.panelLight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (entry.symptoms.trim().isNotEmpty)
                      _DissociationAnswerRow(
                        title: l10n.dissociationSymptomsTitle,
                        content: entry.symptoms.trim(),
                      ),
                    if (entry.triggers.trim().isNotEmpty)
                      _DissociationAnswerRow(
                        title: l10n.dissociationTriggersTitle,
                        content: entry.triggers.trim(),
                      ),
                    if (entry.vulnerability.trim().isNotEmpty)
                      _DissociationAnswerRow(
                        title: l10n.dissociationVulnerabilityLabel,
                        content: entry.vulnerability.trim(),
                      ),
                    if (entry.earlyWarnings.trim().isNotEmpty)
                      _DissociationAnswerRow(
                        title: l10n.dissociationEarlyWarningsLabel,
                        content: entry.earlyWarnings.trim(),
                      ),
                    if (entry.skillsTried.trim().isNotEmpty)
                      _DissociationSkillsRow(
                        title: l10n.dissociationSkillsTriedTitle,
                        skillsTried: entry.skillsTried.trim(),
                        helpful: entry.skillsHelpful,
                      ),
                    if (entry.consequences.trim().isNotEmpty)
                      _DissociationAnswerRow(
                        title: l10n.stepConsequencesTitle,
                        content: entry.consequences.trim(),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DissociationAnswerRow extends StatelessWidget {
  const _DissociationAnswerRow({
    required this.title,
    required this.content,
  });

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 118,
          child: Text(
            title,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
        ),
        const SizedBox(width: LogbookGaps.small),
        Expanded(
          child: Text(
            content,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.3,
            ),
          ),
        ),
      ],
    ),
  );
}

class _DissociationSkillsRow extends StatelessWidget {
  const _DissociationSkillsRow({
    required this.title,
    required this.skillsTried,
    required this.helpful,
  });

  final String title;
  final String skillsTried;
  final GoalStatus? helpful;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 118,
          child: Text(
            title,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
        ),
        const SizedBox(width: LogbookGaps.small),
        Expanded(
          child: Text(
            skillsTried,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.3,
            ),
          ),
        ),
        if (helpful != null) ...[
          const SizedBox(width: LogbookGaps.small),
          GoalStatusBadge(status: helpful),
        ],
      ],
    ),
  );
}
