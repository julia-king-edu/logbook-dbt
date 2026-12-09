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
  DateTime? occurredAt,
}) async {
  final saved = await database.loadCrisisAnalysis(crisisKey);
  if (!context.mounted) return;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _ChainAnalysisWizard(
      database: database,
      crisisKey: crisisKey,
      dayKey: dayKey,
      hour: hour,
      tension: tension,
      occurredAt: occurredAt,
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
    this.occurredAt,
  });

  final LogbookDatabase database;
  final String crisisKey;
  final int dayKey;
  final int hour;
  final int tension;
  final DateTime? occurredAt;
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
  late final List<FocusNode> focusNodes = List.generate(
    5,
    (index) => FocusNode(),
  );
  int page = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        focusNodes[0].requestFocus();
        answers[0].selection = TextSelection.fromPosition(
          TextPosition(offset: answers[0].text.length),
        );
      }
    });
  }

  @override
  void dispose() {
    for (final controller in answers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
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
          occurredAt: widget.occurredAt,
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        focusNodes[page].requestFocus();
        answers[page].selection = TextSelection.fromPosition(
          TextPosition(offset: answers[page].text.length),
        );
      }
    });
  }

  void back() {
    if (page > 0) {
      setState(() => page--);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          focusNodes[page].requestFocus();
          answers[page].selection = TextSelection.fromPosition(
            TextPosition(offset: answers[page].text.length),
          );
        }
      });
    }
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

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          LogbookPaddings.padLarge,
          LogbookPaddings.padSmall,
          LogbookPaddings.padLarge,
          MediaQuery.viewInsetsOf(context).bottom + LogbookPaddings.padLarge,
        ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.history_edu_rounded, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Text(
                l10n.deferredAnalysisTitle,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textHuge,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                '${page + 1} / ${pages.length}',
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          Text(
            widget.trigger,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.35,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          LinearProgressIndicator(
            value: (page + 1) / pages.length,
            backgroundColor: LogbookColors.panelLight,
            color: LogbookColors.aqua,
            minHeight: 4,
            borderRadius: BorderRadius.circular(LogbookRadii.small),
          ),
          const SizedBox(height: LogbookGaps.large),
          Text(
            current.$1,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontSize: LogbookFontSizes.textSmall,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          Text(
            current.$2,
            style: const TextStyle(
              fontSize: LogbookFontSizes.textLarge,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          TextField(
            key: ValueKey(page),
            controller: answers[page],
            focusNode: focusNodes[page],
            minLines: 3,
            maxLines: 6,
            autofocus: true,
            textInputAction: page == pages.length - 1
                ? TextInputAction.done
                : TextInputAction.next,
            onSubmitted: (_) => next(),
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: l10n.analysisInputHint,
              hintStyle: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
                fontStyle: FontStyle.italic,
              ),
              filled: true,
              fillColor: LogbookColors.deepTeal,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Row(
            children: [
              if (page > 0)
                TextButton(
                  onPressed: back,
                  child: Text(
                    l10n.back,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
              const Spacer(),
              FilledButton.icon(
                onPressed: next,
                icon: Icon(
                  page == pages.length - 1
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                ),
                label: Text(
                  page == pages.length - 1 ? l10n.finish : l10n.continueAction,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: LogbookColors.aqua,
                  foregroundColor: LogbookColors.ink,
                ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}
