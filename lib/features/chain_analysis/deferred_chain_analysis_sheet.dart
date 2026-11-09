import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../l10n/app_localizations.dart';

Future<void> showDeferredChainAnalysisSheet(
  BuildContext context, {
  required LogbookDatabase database,
  required String crisisKey,
  required int dayKey,
  required int hour,
  required int tension,
  required String trigger,
}) async {
  final saved = await database.loadCrisisAnalysis(crisisKey);
  if (!context.mounted) return;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _ChainAnalysisWizard(
      database: database,
      crisisKey: crisisKey,
      dayKey: dayKey,
      hour: hour,
      tension: tension,
      trigger: trigger,
      initialAnswers: saved?.answers ?? const ['', '', '', '', ''],
    ),
  );
}

class _ChainAnalysisWizard extends StatefulWidget {
  const _ChainAnalysisWizard({
    required this.database,
    required this.crisisKey,
    required this.dayKey,
    required this.hour,
    required this.tension,
    required this.trigger,
    required this.initialAnswers,
  });

  final LogbookDatabase database;
  final String crisisKey;
  final int dayKey;
  final int hour;
  final int tension;
  final String trigger;
  final List<String> initialAnswers;

  @override
  State<_ChainAnalysisWizard> createState() => _ChainAnalysisWizardState();
}

class _ChainAnalysisWizardState extends State<_ChainAnalysisWizard> {
  late final List<TextEditingController> answers = List.generate(
    5,
    (index) => TextEditingController(text: widget.initialAnswers[index]),
  );
  int page = 0;

  @override
  void dispose() {
    for (final controller in answers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> next() async {
    if (page == 4) {
      await widget.database.saveCrisisAnalysis(
        CrisisAnalysis(
          crisisKey: widget.crisisKey,
          dayKey: widget.dayKey,
          hour: widget.hour,
          tension: widget.tension,
          situation: answers[0].text.trim(),
          thoughts: answers[1].text.trim(),
          feelings: answers[2].text.trim(),
          behavior: answers[3].text.trim(),
          consequences: answers[4].text.trim(),
        ),
      );
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }
    setState(() => page++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pages = [
      (l10n.stepSituationTitle, l10n.stepSituationQuestion),
      (l10n.stepThoughtsTitle, l10n.stepThoughtsQuestion),
      (l10n.stepFeelingsTitle, l10n.stepFeelingsQuestion),
      (l10n.stepBehaviorTitle, l10n.stepBehaviorQuestion),
      (l10n.stepConsequencesTitle, l10n.stepConsequencesQuestion),
    ];
    final current = pages[page];

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        6,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.history_edu_rounded, color: LogbookColors.aqua),
              const SizedBox(width: 10),
              Text(
                l10n.deferredAnalysisTitle,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                '${page + 1} / ${pages.length}',
                style: const TextStyle(color: LogbookColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            widget.trigger,
            style: const TextStyle(color: LogbookColors.muted, height: 1.35),
          ),
          const SizedBox(height: 18),
          LinearProgressIndicator(
            value: (page + 1) / pages.length,
            backgroundColor: LogbookColors.panelLight,
            color: LogbookColors.aqua,
            minHeight: 5,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 22),
          Text(
            current.$1,
            style: const TextStyle(
              color: LogbookColors.aqua,
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            current.$2,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: answers[page],
            minLines: 4,
            maxLines: 7,
            autofocus: true,
            textInputAction: page == pages.length - 1
                ? TextInputAction.done
                : TextInputAction.next,
            onSubmitted: (_) => next(),
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: l10n.analysisInputHint,
              hintStyle: const TextStyle(color: LogbookColors.muted),
              filled: true,
              fillColor: LogbookColors.deepTeal,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              if (page > 0)
                TextButton(
                  onPressed: () => setState(() => page--),
                  child: Text(l10n.back),
                ),
              const Spacer(),
              FilledButton.icon(
                onPressed: next,
                icon: Icon(
                  page == pages.length - 1
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                ),
                label: Text(page == pages.length - 1 ? l10n.finish : l10n.continueAction),
                style: FilledButton.styleFrom(
                  backgroundColor: LogbookColors.aqua,
                  foregroundColor: LogbookColors.ink,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
