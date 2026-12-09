import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/dissociation_entry.dart';
import '../../l10n/app_localizations.dart';
import '../shared/goal_status_widgets.dart';

/// Opens the 5-tab wizard for analyzing a logged dissociation episode.
Future<void> showDissociationAnalysisSheet(
  BuildContext context, {
  required LogbookDatabase database,
  required DissociationEntry entry,
  required String hourLabel,
  int dayStartHour = 0,
}) async {
  final saved = await database.loadDissociationEntryByMillis(
    entry.occurredAt.millisecondsSinceEpoch,
    dayStartHour: dayStartHour,
  );
  if (!context.mounted) return;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _DissociationAnalysisWizard(
      database: database,
      initialEntry: saved ?? entry,
      hourLabel: hourLabel,
    ),
  );
}

class _DissociationAnalysisWizard extends StatefulWidget {
  const _DissociationAnalysisWizard({
    required this.database,
    required this.initialEntry,
    required this.hourLabel,
  });

  final LogbookDatabase database;
  final DissociationEntry initialEntry;
  final String hourLabel;

  @override
  State<_DissociationAnalysisWizard> createState() =>
      _DissociationAnalysisWizardState();
}

class _DissociationAnalysisWizardState
    extends State<_DissociationAnalysisWizard> {
  late final TextEditingController _symptomsCtrl = TextEditingController(
    text: widget.initialEntry.symptoms,
  );
  late final TextEditingController _triggersCtrl = TextEditingController(
    text: widget.initialEntry.triggers,
  );
  late final TextEditingController _vulnerabilityCtrl = TextEditingController(
    text: widget.initialEntry.vulnerability,
  );
  late final TextEditingController _earlyWarningsCtrl = TextEditingController(
    text: widget.initialEntry.earlyWarnings,
  );
  late final TextEditingController _skillsTriedCtrl = TextEditingController(
    text: widget.initialEntry.skillsTried,
  );
  late final TextEditingController _consequencesCtrl = TextEditingController(
    text: widget.initialEntry.consequences,
  );

  late final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  late GoalStatus? _skillsHelpful =
      widget.initialEntry.skillsTried.trim().isNotEmpty
          ? widget.initialEntry.skillsHelpful
          : null;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusForPage(0);
      }
    });
  }

  void _focusForPage(int pageIndex) {
    final nodeIndex = switch (pageIndex) {
      0 => 0, // symptoms
      1 => 1, // triggers
      2 => 2, // vulnerability
      3 => 4, // skillsTried
      4 => 5, // consequences
      _ => 0,
    };
    final ctrl = switch (pageIndex) {
      0 => _symptomsCtrl,
      1 => _triggersCtrl,
      2 => _vulnerabilityCtrl,
      3 => _skillsTriedCtrl,
      4 => _consequencesCtrl,
      _ => _symptomsCtrl,
    };
    _focusNodes[nodeIndex].requestFocus();
    ctrl.selection = TextSelection.fromPosition(
      TextPosition(offset: ctrl.text.length),
    );
  }

  @override
  void dispose() {
    _symptomsCtrl.dispose();
    _triggersCtrl.dispose();
    _vulnerabilityCtrl.dispose();
    _earlyWarningsCtrl.dispose();
    _skillsTriedCtrl.dispose();
    _consequencesCtrl.dispose();
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  Future<void> _next() async {
    if (_page == 4) {
      final hasSkills = _skillsTriedCtrl.text.trim().isNotEmpty;
      await widget.database.saveDissociationEntry(
        widget.initialEntry.copyWith(
          active: true,
          symptoms: _symptomsCtrl.text.trim(),
          intensity: widget.initialEntry.intensity,
          triggers: _triggersCtrl.text.trim(),
          vulnerability: _vulnerabilityCtrl.text.trim(),
          earlyWarnings: _earlyWarningsCtrl.text.trim(),
          skillsTried: _skillsTriedCtrl.text.trim(),
          skillsHelpful: hasSkills ? _skillsHelpful : null,
          consequences: _consequencesCtrl.text.trim(),
        ),
      );
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }
    setState(() => _page++);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusForPage(_page);
      }
    });
  }

  void _back() {
    if (_page > 0) {
      setState(() => _page--);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusForPage(_page);
        }
      });
    }
  }

  InputDecoration _inputDecoration(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      color: LogbookColors.muted.withValues(alpha: kHintTextOpacity),
      fontSize: LogbookFontSizes.textSmall,
      fontStyle: FontStyle.italic,
    ),
    filled: true,
    fillColor: LogbookColors.editableFieldFill,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LogbookRadii.medium),
      borderSide: BorderSide(color: LogbookColors.panelLight),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LogbookRadii.medium),
      borderSide: BorderSide(color: LogbookColors.panelLight),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const totalPages = 5;

    final sectionTag = switch (_page) {
      0 => l10n.dissociationSymptomsTitle,
      1 => l10n.dissociationTriggersTitle,
      2 => l10n.dissociationVulnerabilityEarlyTitle,
      3 => l10n.dissociationSkillsTriedTitle,
      _ => l10n.stepConsequencesTitle,
    };

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          LogbookPaddings.padLarge,
          LogbookPaddings.padSmall,
          LogbookPaddings.padLarge,
          MediaQuery.viewInsetsOf(context).bottom + LogbookPaddings.padLarge,
        ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.blur_on_rounded, color: LogbookColors.aqua),
                const SizedBox(width: LogbookGaps.small),
                Text(
                  l10n.dissociationHeader,
                  style: const TextStyle(
                    fontSize: LogbookFontSizes.textHuge,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_page + 1} / $totalPages',
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.small),
            Text(
              l10n.dissociationTrigger(widget.hourLabel),
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
                height: 1.35,
              ),
            ),
            const SizedBox(height: LogbookGaps.medium),
            LinearProgressIndicator(
              value: (_page + 1) / totalPages,
              backgroundColor: LogbookColors.panelLight,
              color: LogbookColors.aqua,
              minHeight: 4,
              borderRadius: BorderRadius.circular(LogbookRadii.small),
            ),
            const SizedBox(height: LogbookGaps.large),
            Text(
              sectionTag,
              style: TextStyle(
                color: LogbookColors.aqua,
                fontSize: LogbookFontSizes.textSmall,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            if (_page == 0) ...[
              TextField(
                key: const ValueKey('dissociation_symptoms'),
                controller: _symptomsCtrl,
                focusNode: _focusNodes[0],
                minLines: 3,
                maxLines: 5,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _next(),
                textCapitalization: TextCapitalization.sentences,
                decoration: _inputDecoration(l10n.dissociationSymptomsHint),
              ),
            ] else if (_page == 1) ...[
              TextField(
                key: const ValueKey('dissociation_triggers'),
                controller: _triggersCtrl,
                focusNode: _focusNodes[1],
                minLines: 3,
                maxLines: 6,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _next(),
                textCapitalization: TextCapitalization.sentences,
                decoration: _inputDecoration(l10n.dissociationTriggersHint),
              ),
            ] else if (_page == 2) ...[
              Text(
                l10n.dissociationVulnerabilityLabel,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textMedium,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: LogbookGaps.tiny),
              TextField(
                key: const ValueKey('dissociation_vulnerability'),
                controller: _vulnerabilityCtrl,
                focusNode: _focusNodes[2],
                minLines: 2,
                maxLines: 4,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _focusNodes[3].requestFocus(),
                textCapitalization: TextCapitalization.sentences,
                decoration: _inputDecoration(
                  l10n.dissociationVulnerabilityHint,
                ),
              ),
              const SizedBox(height: LogbookGaps.medium),
              Text(
                l10n.dissociationEarlyWarningsLabel,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textMedium,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: LogbookGaps.tiny),
              TextField(
                key: const ValueKey('dissociation_early_warnings'),
                controller: _earlyWarningsCtrl,
                focusNode: _focusNodes[3],
                minLines: 2,
                maxLines: 4,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _next(),
                textCapitalization: TextCapitalization.sentences,
                decoration: _inputDecoration(
                  l10n.dissociationEarlyWarningsHint,
                ),
              ),
            ] else if (_page == 3) ...[
              TextField(
                key: const ValueKey('dissociation_skills_tried'),
                controller: _skillsTriedCtrl,
                focusNode: _focusNodes[4],
                minLines: 3,
                maxLines: 5,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _next(),
                textCapitalization: TextCapitalization.sentences,
                onChanged: (text) {
                  setState(() {
                    if (text.trim().isEmpty) {
                      _skillsHelpful = null;
                    }
                  });
                },
                decoration: _inputDecoration(l10n.dissociationSkillsTriedHint),
              ),
              const SizedBox(height: LogbookGaps.medium),
              GoalStatusSelector(
                title: l10n.dissociationSkillsHelpfulLabel,
                value: _skillsHelpful,
                enabled: _skillsTriedCtrl.text.trim().isNotEmpty,
                allowPartial: true,
                onChanged: (val) => setState(() => _skillsHelpful = val),
              ),
            ] else ...[
              Text(
                l10n.stepConsequencesQuestion,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textLarge,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              TextField(
                key: const ValueKey('dissociation_consequences'),
                controller: _consequencesCtrl,
                focusNode: _focusNodes[5],
                minLines: 3,
                maxLines: 6,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _next(),
                textCapitalization: TextCapitalization.sentences,
                decoration: _inputDecoration(l10n.analysisInputHint),
              ),
            ],
            const SizedBox(height: LogbookGaps.medium),
            Row(
              children: [
                if (_page > 0)
                  TextButton(
                    onPressed: _back,
                    child: Text(
                      l10n.back,
                      style: const TextStyle(
                        fontSize: LogbookFontSizes.textMedium,
                      ),
                    ),
                  ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: _next,
                  icon: Icon(
                    _page == totalPages - 1
                        ? Icons.check_rounded
                        : Icons.arrow_forward_rounded,
                  ),
                  label: Text(
                    _page == totalPages - 1
                        ? l10n.finish
                        : l10n.continueAction,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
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
      ),
    );
  }
}
