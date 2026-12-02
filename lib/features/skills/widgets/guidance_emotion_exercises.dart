part of 'skill_guidance_sheet.dart';

extension _GuidanceEmotionExercises on _SkillGuidanceSheetState {
  Widget _buildOppositeActionContent(AppLocalizations l10n) {
    final emotions = l10n.skills.oppositeEmotions;

    if (_selectedOppositeEmotionKey != null &&
        emotions.containsKey(_selectedOppositeEmotionKey)) {
      final item = emotions[_selectedOppositeEmotionKey]!;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextButton.icon(
            onPressed: () => _updateState(() => _selectedOppositeEmotionKey = null),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: Text(l10n.skills.backToEmotions),
            style: TextButton.styleFrom(
              foregroundColor: LogbookColors.aqua,
              padding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          Text(
            item.$1,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textTitle,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Container(
            width: double.infinity,
            padding: LogbookInsets.card,
            decoration: BoxDecoration(
              color: LogbookColors.coral.withValues(alpha: .15),
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(
                color: LogbookColors.coral.withValues(alpha: .5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.bolt_rounded, color: LogbookColors.coral, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      l10n.skills.actionUrgeTitle,
                      style: TextStyle(
                        color: LogbookColors.coral,
                        fontWeight: FontWeight.w800,
                        fontSize: LogbookFontSizes.textLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
                Text(
                  item.$2,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textLarge,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Container(
            width: double.infinity,
            padding: LogbookInsets.card,
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.aqua),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.swap_horiz_rounded, color: LogbookColors.aqua, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      l10n.skills.oppositeActionTitle,
                      style: TextStyle(
                        color: LogbookColors.aqua,
                        fontWeight: FontWeight.w800,
                        fontSize: LogbookFontSizes.textLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
                Text(
                  item.$3,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textLarge,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.oppositePrompt,
          style: TextStyle(
            color: LogbookColors.mint.withValues(alpha: .9),
            fontSize: LogbookFontSizes.textLarge,
            height: 1.4,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        for (final entry in emotions.entries) ...[
          InkWell(
            onTap: () => _updateState(() => _selectedOppositeEmotionKey = entry.key),
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            child: Container(
              width: double.infinity,
              padding: LogbookInsets.card,
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: LogbookColors.deepTeal,
                borderRadius: BorderRadius.circular(LogbookRadii.card),
                border: Border.all(color: LogbookColors.panelLight),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: LogbookColors.aqua.withValues(alpha: .15),
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                    ),
                    child: Icon(Icons.psychology_rounded, color: LogbookColors.aqua, size: 20),
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.value.$1,
                          style: TextStyle(
                            color: LogbookColors.mint,
                            fontSize: LogbookFontSizes.textLarge,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          entry.value.$2,
                          style: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textMedium,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: LogbookColors.aqua),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 10. Fakten prüfen
  // ---------------------------------------------------------------------------
  Widget _buildCheckFactsContent(AppLocalizations l10n) {
    final steps = l10n.skills.checkFactsSteps;

    return Column(
      children: [
        for (final s in steps) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle_outline_rounded, color: LogbookColors.aqua, size: 20),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    s,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 11. Gefühlswellen reiten (Emotion surfing)
  // ---------------------------------------------------------------------------
  Widget _buildEmotionWaveContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        children: [
          Icon(Icons.tsunami_rounded, color: LogbookColors.aqua, size: 56),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            l10n.skills.emotionWaveNote,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textMedium,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 12. Radikale Akzeptanz
  // ---------------------------------------------------------------------------
  Widget _buildRadicalAcceptanceContent(AppLocalizations l10n) {
    final statements = l10n.skills.radicalAcceptanceStatements;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.skills.radicalAcceptanceFormulaTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.radicalAcceptanceFormula,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.radicalAcceptanceDetail,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textMedium,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.large),
        Text(
          l10n.skills.radicalAcceptanceStatementsTitle,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: LogbookFontSizes.textLarge,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (final statement in statements) ...[
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: LogbookColors.panel,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.format_quote_rounded, color: LogbookColors.aqua, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    statement,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textLarge,
                      fontStyle: FontStyle.italic,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 13a. Innere Bereitschaft
  // ---------------------------------------------------------------------------
  Widget _buildWillingnessContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.skills.willingHandsTitle,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.skills.willingHandsDetail,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textMedium,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 13b. Leichtes Lächeln
  // ---------------------------------------------------------------------------
  Widget _buildHalfSmileContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.skills.halfSmileTitle,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.skills.halfSmileDetail,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textMedium,
              height: 1.35,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          for (final sit in l10n.skills.halfSmileSituations) ...[
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: LogbookGaps.tiny),
                  padding: LogbookInsets.cardTight,
                  decoration: BoxDecoration(
                    color: LogbookColors.panel,
                    borderRadius: BorderRadius.circular(LogbookRadii.small),
                    border: Border.all(color: LogbookColors.panelLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sit.$1,
                        style: TextStyle(
                          color: LogbookColors.aqua,
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        sit.$2,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
  }

  Widget _buildWhatMakesDifferenceContent(AppLocalizations l10n) {
    final pairs = l10n.skills.whatMakesDifferencePairs;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.whatMakesDifferenceIntro,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        for (int i = 0; i < pairs.length; i++) ...[
          Container(
            width: double.infinity,
            padding: LogbookInsets.cardTight,
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pairs[i].$1,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  pairs[i].$2,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textSmall,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          if (i < pairs.length - 1) const SizedBox(height: LogbookGaps.small),
        ],
      ],
    );
  }

  Widget _buildProsConsContent(AppLocalizations l10n) {
    Widget buildCell(String key, Color accent) {
      final ctrl = _prosConsControllers.putIfAbsent(
        key,
        () => TextEditingController(),
      );
      return TextField(
        controller: ctrl,
        minLines: 2,
        maxLines: null,
        style: TextStyle(
          color: LogbookColors.mint,
          fontSize: LogbookFontSizes.textSmall,
        ),
        decoration: InputDecoration(
          hintText: l10n.skills.prosConsEmptyHint,
          hintStyle: TextStyle(
            color: LogbookColors.muted.withValues(alpha: kHintTextOpacity),
            fontSize: LogbookFontSizes.textTiny,
          ),
          isDense: true,
          contentPadding: const EdgeInsets.all(8),
          filled: true,
          fillColor: LogbookColors.editableFieldFill,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(LogbookRadii.small),
            borderSide: BorderSide(color: accent.withValues(alpha: .35)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(LogbookRadii.small),
            borderSide: BorderSide(color: accent.withValues(alpha: .35)),
          ),
        ),
      );
    }

    Widget buildMatrix({
      required String title,
      required Color accent,
      required String prefix,
    }) {
      return Container(
        width: double.infinity,
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: accent.withValues(alpha: .45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w800,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            Row(
              children: [
                const SizedBox(width: 72),
                Expanded(
                  child: Text(
                    l10n.skills.prosConsProsLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: LogbookColors.positiveGreen,
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.skills.prosConsConsLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: LogbookColors.coral,
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 72,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      l10n.skills.prosConsShortTermLabel,
                      style: TextStyle(
                        color: LogbookColors.muted,
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textTiny,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: buildCell(
                    '${prefix}_short_pro',
                    LogbookColors.positiveGreen,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: buildCell('${prefix}_short_con', LogbookColors.coral),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 72,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      l10n.skills.prosConsLongTermLabel,
                      style: TextStyle(
                        color: LogbookColors.muted,
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textTiny,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: buildCell(
                    '${prefix}_long_pro',
                    LogbookColors.positiveGreen,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: buildCell('${prefix}_long_con', LogbookColors.coral),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        buildMatrix(
          title: l10n.skills.prosConsProblemHeader,
          accent: LogbookColors.coral,
          prefix: 'prob',
        ),
        const SizedBox(height: LogbookGaps.small),
        buildMatrix(
          title: l10n.skills.prosConsSkillsHeader,
          accent: LogbookColors.positiveGreen,
          prefix: 'skill',
        ),
      ],
    );
  }

  Widget _buildStepListContent(
    List<(String, String)> steps,
    int selectedIndex,
    ValueChanged<int> onSelect,
  ) {
    return Column(
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          InkWell(
            onTap: () => onSelect(i),
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            child: Container(
              width: double.infinity,
              padding: LogbookInsets.cardTight,
              decoration: BoxDecoration(
                color: selectedIndex == i
                    ? LogbookColors.panel
                    : LogbookColors.deepTeal,
                borderRadius: BorderRadius.circular(LogbookRadii.card),
                border: Border.all(
                  color: selectedIndex == i
                      ? LogbookColors.aqua
                      : LogbookColors.panelLight,
                  width: selectedIndex == i ? 2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    steps[i].$1,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textMedium,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    steps[i].$2,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (i < steps.length - 1) const SizedBox(height: LogbookGaps.small),
        ],
      ],
    );
  }

  Widget _buildProblemSolutionAnalysisContent(AppLocalizations l10n) =>
      _buildStepListContent(
        l10n.skills.problemSolutionSteps,
        _problemSolutionStep,
        (i) => _updateState(() => _problemSolutionStep = i),
      );

  Widget _buildFourStepsNewWayContent(AppLocalizations l10n) =>
      _buildStepListContent(
        l10n.skills.fourStepsNewWay,
        _fourStepsIndex,
        (i) => _updateState(() => _fourStepsIndex = i),
      );

  // ---------------------------------------------------------------------------
  // 15. Positive Erlebnisse aufbauen
  // ---------------------------------------------------------------------------
  Widget _buildPositiveEventsContent(AppLocalizations l10n) {
    final suggestions = l10n.skills.positiveEventsSuggestions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.positiveEventsTitle,
          style: TextStyle(
            color: LogbookColors.mint,
            fontSize: LogbookFontSizes.textMedium,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (final s in suggestions) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
            ),
            child: Row(
              children: [
                Icon(Icons.wb_sunny_rounded, color: LogbookColors.amber, size: 20),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    s,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

}
