part of 'skill_guidance_sheet.dart';

extension _GuidanceCrisisExercises on _SkillGuidanceSheetState {
  Widget _buildSensoryStimuliContent(AppLocalizations l10n) {
    final allItems = _mergedSubItems(
      'sensory_stimuli',
      PredefinedSkills.sensoryStimuliItems,
    );
    final favoriteIds = _libraryState.favoriteSenseItems;

    // Filter by tab
    final filtered = _selectedSense == 'alle'
        ? allItems
        : allItems.where((i) => i.sense == _selectedSense).toList();

    // Sort so favorites are at the top
    final sorted = List<SenseItem>.from(filtered)
      ..sort((a, b) {
        final aFav = favoriteIds.contains(a.id);
        final bFav = favoriteIds.contains(b.id);
        if (aFav && !bFav) return -1;
        if (!aFav && bFav) return 1;
        return 0;
      });

    final displayed = _showAllSensoryItems
        ? sorted
        : sorted.where((i) => favoriteIds.contains(i.id)).toList();
    final hasHiddenItems = filtered.length > displayed.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _senseFilterChip('alle', l10n.skills.senseFilterLabel('alle')),
              _senseFilterChip('spüren', l10n.skills.senseFilterLabel('spüren')),
              _senseFilterChip('schmecken', l10n.skills.senseFilterLabel('schmecken')),
              _senseFilterChip('riechen', l10n.skills.senseFilterLabel('riechen')),
              _senseFilterChip('hören', l10n.skills.senseFilterLabel('hören')),
              _senseFilterChip('sehen', l10n.skills.senseFilterLabel('sehen')),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        if (displayed.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: LogbookGaps.medium),
            child: Text(
              l10n.skills.sensoryNoFavorites,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
          )
        else
          for (final item in displayed) ...[
            _buildSenseItemCard(item, favoriteIds.contains(item.id), l10n),
            const SizedBox(height: LogbookGaps.small),
          ],
        if (_showAllSensoryItems) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: LogbookGaps.small),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showAddCustomSubSkillDialog(
                  parentSkillId: 'sensory_stimuli',
                  l10n: l10n,
                ),
                icon: Icon(Icons.add_rounded, size: 18, color: LogbookColors.aqua),
                label: Text(
                  l10n.skills.addCustomSubSkillButton,
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
        ],
        if (hasHiddenItems || _showAllSensoryItems)
          Padding(
            padding: const EdgeInsets.only(top: LogbookGaps.tiny),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _updateState(
                  () => _showAllSensoryItems = !_showAllSensoryItems,
                ),
                icon: Icon(
                  _showAllSensoryItems
                      ? Icons.star_rounded
                      : Icons.unfold_more_rounded,
                  size: 18,
                  color: LogbookColors.aqua,
                ),
                label: Text(
                  _showAllSensoryItems
                      ? l10n.skills.sensoryShowFavoritesOnly
                      : l10n.skills.sensoryShowAll(filtered.length),
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _senseFilterChip(String senseKey, String label) {
    final isSelected = _selectedSense == senseKey;
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (val) {
          if (val) _updateState(() => _selectedSense = senseKey);
        },
        selectedColor: LogbookColors.aqua,
        backgroundColor: LogbookColors.panel,
        labelStyle: TextStyle(
          color: isSelected ? LogbookColors.ink : LogbookColors.mint,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          fontSize: LogbookFontSizes.textMedium,
        ),
        side: BorderSide.none,
      ),
    );
  }

  Widget _buildSenseItemCard(
    SenseItem item,
    bool isFavorite,
    AppLocalizations l10n,
  ) {
    final isCustom = item.id.startsWith('custom_sub_');
    final displayTitle = isCustom ? item.title : item.localizedTitle(l10n);
    final displayDesc =
        isCustom ? item.description : item.localizedDescription(l10n);
    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(
          color: isFavorite ? LogbookColors.aqua : LogbookColors.panelLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: LogbookColors.aqua.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(LogbookRadii.medium),
                ),
                child: Icon(item.icon, color: LogbookColors.aqua, size: 18),
              ),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayTitle,
                      style: TextStyle(
                        color: LogbookColors.mint,
                        fontSize: LogbookFontSizes.textMedium,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l10n.skills.senseFilterLabel(item.sense).toUpperCase(),
                      style: TextStyle(
                        color: LogbookColors.aqua,
                        fontSize: LogbookFontSizes.textTiny,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              if (isCustom)
                IconButton(
                  tooltip: l10n.skills.customDeleteAction,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: LogbookColors.coral,
                  ),
                  onPressed: () async {
                    final updatedCustom = _libraryState.customSenseItems
                        .where((e) => e.id != item.id)
                        .toList();
                    final updatedFavs = _libraryState.favoriteSenseItems
                        .where((id) => id != item.id)
                        .toList();
                    final updated = _libraryState.copyWith(
                      customSenseItems: updatedCustom,
                      favoriteSenseItems: updatedFavs,
                    );
                    _updateState(() {
                      _libraryState = updated;
                    });
                    await widget.onSave(updated);
                  },
                ),
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
                  color: isFavorite ? LogbookColors.amber : LogbookColors.muted,
                ),
                onPressed: () async {
                  final newFavs = List<String>.from(
                    _libraryState.favoriteSenseItems,
                  );
                  if (isFavorite) {
                    newFavs.remove(item.id);
                  } else {
                    newFavs.add(item.id);
                  }
                  final updated = _libraryState.copyWith(
                    favoriteSenseItems: newFavs,
                  );
                  _updateState(() {
                    _libraryState = updated;
                  });
                  await widget.onSave(updated);
                },
              ),
            ],
          ),
          if (displayDesc.isNotEmpty) ...[
            const SizedBox(height: LogbookGaps.tiny),
            Text(
              displayDesc,
              style: TextStyle(
                color: LogbookColors.mint,
                fontSize: LogbookFontSizes.textMedium,
                height: 1.35,
              ),
            ),
          ],
          if (item.id == 'augenbewegung' && _eyeController != null) ...[
            const SizedBox(height: LogbookGaps.small),
            Container(
              height: 36,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: LogbookColors.panel,
                borderRadius: BorderRadius.circular(LogbookRadii.small),
                border: Border.all(color: LogbookColors.panelLight),
              ),
              child: AnimatedBuilder(
                animation: _eyeController!,
                builder: (context, _) {
                  final t = Curves.easeInOut.transform(_eyeController!.value);
                  return Align(
                    alignment: Alignment(-1.0 + 2.0 * t, 0),
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: LogbookColors.aqua,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
          if (item.safetyWarning != null) ...[
            const SizedBox(height: LogbookGaps.small),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: LogbookColors.coral.withValues(alpha: .15),
                borderRadius: BorderRadius.circular(LogbookRadii.small),
                border: Border.all(
                  color: LogbookColors.coral.withValues(alpha: .5),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded, color: LogbookColors.coral, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      item.localizedSafetyWarning(l10n) ?? item.safetyWarning!,
                      style: TextStyle(
                        color: LogbookColors.coral,
                        fontSize: LogbookFontSizes.textTiny,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (item.timerSeconds != null) ...[
            const SizedBox(height: LogbookGaps.small),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: () => _startTimer(item.timerSeconds!),
                  icon: const Icon(Icons.timer_outlined, size: 16),
                  label: Text(
                    '${l10n.skills.timerStartLabel} (${item.timerSeconds}s)',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: LogbookColors.aqua,
                    foregroundColor: LogbookColors.ink,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
                if (_timerRunning && _timerTotalSeconds == item.timerSeconds) ...[
                  const SizedBox(width: LogbookGaps.small),
                  Text(
                    '$_timerRemainingSeconds s',
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontWeight: FontWeight.w800,
                      fontSize: LogbookFontSizes.textLarge,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Beruhigende Atmung (Paced breathing)
  // ---------------------------------------------------------------------------
  Widget _buildPacedBreathingContent(AppLocalizations l10n) {
    return AnimatedBuilder(
      animation: _breathingController!,
      builder: (context, child) {
        // 10 second cycle:
        // 0.0 - 0.3: Inhale (3s) -> progress 0 to 1
        // 0.3 - 0.4: Hold (1s)   -> progress 1
        // 0.4 - 0.9: Exhale (5s) -> progress 1 to 0
        // 0.9 - 1.0: Hold (1s)   -> progress 0
        final t = _breathingController!.value;
        String phaseLabel;
        double circleScale;

        if (t < 0.3) {
          final progress = t / 0.3;
          phaseLabel = l10n.skills.pacedInhale;
          circleScale = 0.65 + 0.35 * progress;
        } else if (t < 0.4) {
          phaseLabel = l10n.skills.pacedHold;
          circleScale = 1.0;
        } else if (t < 0.9) {
          final progress = (t - 0.4) / 0.5;
          phaseLabel = l10n.skills.pacedExhale;
          circleScale = 1.0 - 0.35 * progress;
        } else {
          phaseLabel = l10n.skills.pacedPause;
          circleScale = 0.65;
        }

        return Column(
          children: [
            Text(
              l10n.skills.pacedBreathingRhythm,
              style: TextStyle(
                color: LogbookColors.aqua,
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textLarge,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: LogbookGaps.medium),
            SizedBox(
              height: 290,
              child: Center(
                child: Container(
                  width: 250 * circleScale,
                  height: 250 * circleScale,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LogbookColors.aqua.withValues(alpha: .25 + 0.45 * circleScale),
                    border: Border.all(color: LogbookColors.aqua, width: 4),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _breathingRunning ? phaseLabel : l10n.skills.pacedReady,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontWeight: FontWeight.w800,
                      fontSize: LogbookFontSizes.textHuge,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            const SizedBox(height: LogbookGaps.medium),
            FilledButton.icon(
              onPressed: () {
                _updateState(() {
                  _breathingRunning = !_breathingRunning;
                  if (_breathingRunning) {
                    _breathingController?.repeat();
                  } else {
                    _breathingController?.stop();
                  }
                });
              },
              icon: Icon(
                _breathingRunning
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                _breathingRunning
                    ? l10n.skills.pacedStop
                    : l10n.skills.pacedStart,
              ),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            Text(
              l10n.skills.pacedVagusNote,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textMedium,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // 3. Wallsits / Heißer Stuhl
  // ---------------------------------------------------------------------------
  // ---------------------------------------------------------------------------
  // 3. Körperliche Aktivität (Heißer Stuhl, Seilspringen, Sprinten, etc.)
  // ---------------------------------------------------------------------------
  Widget _buildPhysicalActivityContent(AppLocalizations l10n) {
    final allItems = _mergedSubItems(
      'wallsits',
      PredefinedSkills.physicalActivityItems,
    );
    final favoriteIds = _libraryState.favoriteSenseItems;

    final sorted = List<SenseItem>.from(allItems)
      ..sort((a, b) {
        final aFav = favoriteIds.contains(a.id);
        final bFav = favoriteIds.contains(b.id);
        if (aFav && !bFav) return -1;
        if (!aFav && bFav) return 1;
        return 0;
      });

    final displayed = _showAllPhysicalItems
        ? sorted
        : sorted.where((i) => favoriteIds.contains(i.id)).toList();
    final hasHiddenItems = allItems.length > displayed.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (displayed.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: LogbookGaps.medium),
            child: Text(
              l10n.skills.sensoryNoFavorites,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
          )
        else
          for (final item in displayed) ...[
            _buildSenseItemCard(item, favoriteIds.contains(item.id), l10n),
            const SizedBox(height: LogbookGaps.small),
          ],
        if (_showAllPhysicalItems) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: LogbookGaps.small),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showAddCustomSubSkillDialog(
                  parentSkillId: 'wallsits',
                  l10n: l10n,
                ),
                icon: Icon(Icons.add_rounded, size: 18, color: LogbookColors.aqua),
                label: Text(
                  l10n.skills.addCustomSubSkillButton,
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
        ],
        if (hasHiddenItems || _showAllPhysicalItems)
          Padding(
            padding: const EdgeInsets.only(top: LogbookGaps.tiny),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _updateState(
                  () => _showAllPhysicalItems = !_showAllPhysicalItems,
                ),
                icon: Icon(
                  _showAllPhysicalItems
                      ? Icons.star_rounded
                      : Icons.unfold_more_rounded,
                  size: 18,
                  color: LogbookColors.aqua,
                ),
                label: Text(
                  _showAllPhysicalItems
                      ? l10n.skills.sensoryShowFavoritesOnly
                      : l10n.skills.sensoryShowAll(allItems.length),
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Wortfindung & Kopfrechnen
  // ---------------------------------------------------------------------------
  Widget _buildDistractionWordsMode(AppLocalizations l10n) {
    final categories = l10n.skills.distractionWordCategories;
    final category = categories[_wordCategoryIndex % categories.length];
    final letters = l10n.skills.distractionWordLetters;
    final letter = letters[_wordLetterIndex % letters.length];
    return Container(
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
              Icon(Icons.spellcheck_rounded, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.skills.distractionWordsModeTitle,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textLarge,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.skills.distractionWordsRefreshTooltip,
                onPressed: () => _updateState(() {
                  final rng = Random();
                  _wordLetterIndex = rng.nextInt(1000);
                  _wordCategoryIndex = rng.nextInt(1000);
                }),
                icon: Icon(
                  Icons.refresh_rounded,
                  color: LogbookColors.aqua,
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.medium),
          SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  l10n.skills.distractionWordsPrefix,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textMedium,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: LogbookGaps.medium),
                Text(
                  letter,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontSize: LogbookFontSizes.textTitle,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: LogbookGaps.medium),
                Text(
                  l10n.skills.distractionWordsConnector,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textMedium,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: LogbookGaps.medium),
                Text(
                  category.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontSize: LogbookFontSizes.textHuge,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDistractionMathMode(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.skills.mathNote,
                style: TextStyle(
                  color: LogbookColors.mint.withValues(alpha: .9),
                  fontSize: LogbookFontSizes.textMedium,
                  height: 1.4,
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.skills.distractionMathRefreshTooltip,
              onPressed: () => _updateState(_randomizeDistraction),
              icon: Icon(
                Icons.refresh_rounded,
                color: LogbookColors.aqua,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.medium),

        // Box 1: Start
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.aqua),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.flag_rounded, color: LogbookColors.aqua, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.skills.mathStartBoxTitle(_mathStartVal),
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: LogbookFontSizes.textHuge,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.mathStartBoxInstruction,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textMedium,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Arrow from Box 1 to Box 2
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(
            child: Icon(
              Icons.arrow_downward_rounded,
              color: LogbookColors.aqua,
              size: 28,
            ),
          ),
        ),

        // Box 2: - N (3..9)
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: Column(
            children: [
              Text(
                '- $_mathSubtrahend',
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textTitle,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.distractionMathRule(_mathSubtrahend),
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textMedium,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Arrow from Box 2 to Box 3
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(
            child: Icon(
              Icons.arrow_downward_rounded,
              color: LogbookColors.aqua,
              size: 28,
            ),
          ),
        ),

        // Box 3: x 2
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: Column(
            children: [
              Text(
                l10n.skills.mathStep2BoxTitle,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textTitle,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.mathStep2BoxInstruction,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textMedium,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Cycle repeat indicator
        Container(
          margin: const EdgeInsets.only(top: LogbookGaps.medium),
          padding: LogbookInsets.cardTight,
          decoration: BoxDecoration(
            color: LogbookColors.panel,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.aqua.withValues(alpha: .3)),
          ),
          child: Row(
            children: [
              Icon(Icons.loop_rounded, color: LogbookColors.aqua, size: 24),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.skills.mathCycleRepeatInstruction,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textMedium,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 5. STOPP-Skill
  // ---------------------------------------------------------------------------
  Widget _buildStopSkillContent(AppLocalizations l10n) {
    const icons = [
      Icons.front_hand_rounded,
      Icons.speed_rounded,
      Icons.self_improvement_rounded,
      Icons.hub_rounded,
      Icons.psychology_alt_rounded,
    ];
    final rawSteps = l10n.skills.stopSteps;
    final steps = [
      for (int i = 0; i < rawSteps.length; i++)
        (rawSteps[i].$1, rawSteps[i].$2, icons[i % icons.length]),
    ];

    return Column(
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          InkWell(
            onTap: () => _updateState(() => _stopStep = i),
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            child: Container(
              padding: LogbookInsets.cardTight,
              decoration: BoxDecoration(
                color: _stopStep == i
                    ? LogbookColors.panel
                    : LogbookColors.deepTeal,
                borderRadius: BorderRadius.circular(LogbookRadii.card),
                border: Border.all(
                  color: _stopStep == i
                      ? LogbookColors.aqua
                      : LogbookColors.panelLight,
                  width: _stopStep == i ? 2 : 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(steps[i].$3, color: LogbookColors.aqua, size: 24),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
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
                            fontSize: LogbookFontSizes.textMedium,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 6. Progressive Muskelentspannung (PMR)
  // ---------------------------------------------------------------------------
  Widget _buildPmrContent(AppLocalizations l10n) {
    final bodyParts = l10n.skills.pmrBodyParts;
    final currentPart = bodyParts[_pmrBodyPartIndex % bodyParts.length];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(
              color: _pmrPhase == 1 ? LogbookColors.coral : LogbookColors.aqua,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Text(
                currentPart,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textLarge,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                _pmrPhase == 1
                    ? l10n.skills.pmrTenseTitle
                    : _pmrPhase == 2
                        ? l10n.skills.pmrReleaseTitle
                        : l10n.skills.pmrReadyTitle,
                style: TextStyle(
                  color: _pmrPhase == 1
                      ? LogbookColors.coral
                      : LogbookColors.aqua,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textTitle,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                _pmrPhase == 1
                    ? l10n.skills.pmrTenseDetail(_pmrRemaining)
                    : _pmrPhase == 2
                        ? l10n.skills.pmrReleaseDetail(_pmrRemaining)
                        : l10n.skills.pmrReadyDetail,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textLarge,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              if (_pmrPhase == 2 &&
                  _pmrRemaining <= 5 &&
                  _pmrBodyPartIndex + 1 < bodyParts.length) ...[
                const SizedBox(height: LogbookGaps.small),
                Text(
                  l10n.skills.pmrNextGroupHint(
                    bodyParts[_pmrBodyPartIndex + 1],
                  ),
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontSize: LogbookFontSizes.textMedium,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: () {
                _activeTimer?.cancel();
                _updateState(() {
                  _pmrPhase = 1;
                  _pmrRemaining = 5;
                });
                _activeTimer =
                    Timer.periodic(const Duration(seconds: 1), (timer) {
                  if (_pmrPhase == 1) {
                    if (_pmrRemaining > 1) {
                      _updateState(() => _pmrRemaining--);
                    } else {
                      _updateState(() {
                        _pmrPhase = 2;
                        _pmrRemaining = 15;
                      });
                    }
                  } else if (_pmrPhase == 2) {
                    if (_pmrRemaining > 1) {
                      _updateState(() => _pmrRemaining--);
                    } else if (_pmrBodyPartIndex + 1 < bodyParts.length) {
                      _updateState(() {
                        _pmrBodyPartIndex++;
                        _pmrPhase = 1;
                        _pmrRemaining = 5;
                      });
                    } else {
                      timer.cancel();
                      _updateState(() {
                        _pmrPhase = 0;
                        _pmrBodyPartIndex = 0;
                      });
                    }
                  }
                });
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.skills.pmrStartButton),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            OutlinedButton(
              onPressed: () {
                _activeTimer?.cancel();
                _updateState(() {
                  _pmrPhase = 0;
                  _pmrBodyPartIndex =
                      (_pmrBodyPartIndex + 1) % bodyParts.length;
                });
              },
              child: Text(l10n.skills.pmrNextGroup),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.large),
        Text(
          l10n.skills.pmrBodyPartsTitle,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: LogbookFontSizes.textMedium,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (int i = 0; i < bodyParts.length; i++) ...[
          InkWell(
            onTap: () {
              _activeTimer?.cancel();
              _updateState(() {
                _pmrPhase = 0;
                _pmrBodyPartIndex = i;
              });
            },
            borderRadius: BorderRadius.circular(LogbookRadii.medium),
            child: Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: i == _pmrBodyPartIndex
                    ? LogbookColors.aqua.withValues(alpha: .2)
                    : LogbookColors.deepTeal,
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
                border: Border.all(
                  color: i == _pmrBodyPartIndex
                      ? LogbookColors.aqua
                      : LogbookColors.panelLight,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    i == _pmrBodyPartIndex
                        ? Icons.play_circle_filled_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: i == _pmrBodyPartIndex
                        ? LogbookColors.aqua
                        : LogbookColors.muted,
                    size: 18,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      bodyParts[i],
                      style: TextStyle(
                        color: i == _pmrBodyPartIndex
                            ? LogbookColors.mint
                            : LogbookColors.muted,
                        fontSize: LogbookFontSizes.textMedium,
                        fontWeight: i == _pmrBodyPartIndex
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 7. 5-4-3-2-1 Sinnes-Erdung
  // ---------------------------------------------------------------------------
  Widget _buildGroundingContent(AppLocalizations l10n) {
    final items = l10n.skills.groundingItems;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.groundingPrompt,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textMedium,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (int i = 0; i < items.length; i++) ...[
          CheckboxListTile(
            value: _checkedGrounding.contains('$i'),
            onChanged: (val) {
              _updateState(() {
                if (val == true) {
                  _checkedGrounding.add('$i');
                } else {
                  _checkedGrounding.remove('$i');
                }
              });
            },
            title: Text(
              items[i].$1,
              style: TextStyle(
                color: LogbookColors.mint,
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            subtitle: Text(
              items[i].$2,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textTiny,
              ),
            ),
            activeColor: LogbookColors.aqua,
            checkColor: LogbookColors.ink,
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ],
    );
  }
  // ---------------------------------------------------------------------------
  // 8. Den Augenblick verändern (IMPROVE)
  // ---------------------------------------------------------------------------
  Widget _buildImproveMomentContent(AppLocalizations l10n) {
    final facets = l10n.skills.improveFacets;

    return Column(
      children: [
        for (final f in facets) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.stars_rounded, color: LogbookColors.aqua, size: 20),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        f.$1,
                        style: TextStyle(
                          color: LogbookColors.mint,
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        f.$2,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textMedium,
                          height: 1.3,
                        ),
                      ),
                    ],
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
