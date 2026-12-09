import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/database/logbook_database.dart';
import '../../../core/models/crisis_analysis.dart';
import '../../../core/models/tension_point.dart';
import '../../../l10n/app_localizations.dart';
import '../../chain_analysis/unified_crisis_analysis_sheet.dart';

class TensionCrisisPointCard extends StatelessWidget {
  const TensionCrisisPointCard({
    super.key,
    required this.point,
    required this.analysis,
    required this.crisisKey,
    required this.dayKey,
    required this.hourLabel,
    required this.isLocked,
    required this.database,
    required this.onReload,
    required this.dayStartHour,
    this.enableDissociationChoice = true,
  });

  final TensionPoint point;
  final CrisisAnalysis? analysis;
  final String crisisKey;
  final int dayKey;
  final String hourLabel;
  final bool isLocked;
  final LogbookDatabase database;
  final VoidCallback onReload;
  final int dayStartHour;
  final bool enableDissociationChoice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currentAnalysis = analysis;
    final hasAnswers = currentAnalysis != null &&
        currentAnalysis.answers.any((ans) => ans.trim().isNotEmpty);

    Future<void> openSheet() async {
      await showUnifiedCrisisAnalysisSheet(
        context,
        database: database,
        crisisKey: currentAnalysis?.crisisKey ?? crisisKey,
        dayKey: dayKey,
        hour: point.hour,
        tension: point.tension,
        occurredAt: point.occurredAt ?? point.loggedAt,
        hourLabel: hourLabel,
        dayStartHour: dayStartHour,
        enableDissociationChoice: enableDissociationChoice,
        initialCategory: hasAnswers ? CrisisAnalysisCategory.general : null,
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
                Icons.show_chart_rounded,
                color: hasAnswers ? LogbookColors.purple : LogbookColors.coral,
              ),
              label: Text(
                hasAnswers
                    ? l10n.editCrisisAnalysis(hourLabel)
                    : l10n.analyzeCrisisPoint(hourLabel),
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
          ),
          if (hasAnswers) ...[
            const SizedBox(height: LogbookGaps.tiny),
            InkWell(
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              onTap: isLocked ? null : openSheet,
              child: Container(
                padding: LogbookInsets.cardTight,
                decoration: BoxDecoration(
                  color: LogbookColors.panel,
                  borderRadius: BorderRadius.circular(LogbookRadii.card),
                  border: Border.all(color: LogbookColors.panelLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (currentAnalysis.situation.trim().isNotEmpty)
                      _AnalysisAnswerRow(
                        title: l10n.stepSituationTitle,
                        content: currentAnalysis.situation.trim(),
                      ),
                    if (currentAnalysis.thoughts.trim().isNotEmpty)
                      _AnalysisAnswerRow(
                        title: l10n.stepThoughtsTitle,
                        content: currentAnalysis.thoughts.trim(),
                      ),
                    if (currentAnalysis.feelings.trim().isNotEmpty)
                      _AnalysisAnswerRow(
                        title: l10n.stepFeelingsTitle,
                        content: currentAnalysis.feelings.trim(),
                      ),
                    if (currentAnalysis.behavior.trim().isNotEmpty)
                      _AnalysisAnswerRow(
                        title: l10n.stepBehaviorTitle,
                        content: currentAnalysis.behavior.trim(),
                      ),
                    if (currentAnalysis.consequences.trim().isNotEmpty)
                      _AnalysisAnswerRow(
                        title: l10n.stepConsequencesTitle,
                        content: currentAnalysis.consequences.trim(),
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

class _AnalysisAnswerRow extends StatelessWidget {
  const _AnalysisAnswerRow({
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
          width: 105,
          child: Text(
            title,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
        ),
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
