part of 'skill_guidance_sheet.dart';

extension _GuidanceMindfulnessExercises on _SkillGuidanceSheetState {
  Widget _buildWiseMindContent(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.skills.wiseMindNote,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: LogbookGaps.medium),
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            children: [
              Icon(Icons.psychology_alt_rounded, color: LogbookColors.aqua, size: 48),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.wiseMindImpulseTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.wiseMindImpulse,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textMedium,
                  fontStyle: FontStyle.italic,
                  height: 1.35,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 17. Verbundenheit spüren (Unsichtbares Band)
  // ---------------------------------------------------------------------------
  Widget _buildConnectionTetherContent(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.skills.connectionTetherTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.connectionTetherDetail,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textSmall,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 18. Wahrnehmen ohne Worte (Just notice)
  // ---------------------------------------------------------------------------
  Widget _buildJustNoticeContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        children: [
          Icon(Icons.hearing_rounded, color: LogbookColors.aqua, size: 48),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            l10n.skills.justNoticeNote,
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
  // 19. Beschreiben statt Bewerten
  // ---------------------------------------------------------------------------
  Widget _buildDescribeFactsContent(AppLocalizations l10n) {
    final comparisons = l10n.skills.describeFactsComparisons;

    return Column(
      children: [
        for (final c in comparisons) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.close_rounded, color: LogbookColors.coral, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      c.$2,
                      style: TextStyle(
                        color: LogbookColors.coral,
                        fontWeight: FontWeight.w600,
                        fontSize: LogbookFontSizes.textSmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.check_rounded, color: LogbookColors.positiveGreen, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      c.$4,
                      style: TextStyle(
                        color: LogbookColors.positiveGreen,
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textSmall,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 20. Eins nach dem anderen (One-mindfully)
  // ---------------------------------------------------------------------------
  Widget _buildOneMindfullyContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        children: [
          Icon(Icons.filter_1_rounded, color: LogbookColors.aqua, size: 48),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            l10n.skills.oneMindfullyNote,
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
  // 21. Bodyscan / Körperreise
  // ---------------------------------------------------------------------------
  Widget _buildBodyscanContent(AppLocalizations l10n) {
    final stations = l10n.skills.bodyscanStations;
    final current = stations[_bodyscanIndex];

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            children: [
              Text(
                current.$1,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                current.$2,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textLarge,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
              onPressed: _bodyscanIndex > 0
                  ? () => _updateState(() => _bodyscanIndex--)
                  : null,
              child: Text(l10n.skills.bodyscanBack),
            ),
            const SizedBox(width: LogbookGaps.small),
            FilledButton(
              onPressed: _bodyscanIndex < stations.length - 1
                  ? () => _updateState(() => _bodyscanIndex++)
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
              child: Text(l10n.skills.bodyscanNext),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 22. Atembeobachtung
  // ---------------------------------------------------------------------------
  Widget _buildBreathAwarenessContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        children: [
          Icon(Icons.air_rounded, color: LogbookColors.aqua, size: 48),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            l10n.skills.breathAwarenessNote,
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
  // 23. Gedanken auf Blättern im Fluss
  // ---------------------------------------------------------------------------
  void _addLeafThought() {
    final text = _leafThoughtCtrl.text.trim();
    if (text.isEmpty) return;
    _updateState(() {
      _activeStreamLeaves.add(
        _StreamLeaf(
          id: 'leaf_${DateTime.now().microsecondsSinceEpoch}',
          thought: text,
          createdAtMs: DateTime.now().millisecondsSinceEpoch,
          laneFraction: 0.15 + Random().nextDouble() * 0.7,
        ),
      );
      _leafThoughtCtrl.clear();
    });
  }

  Widget _buildFloatingLeafWidget(
    _StreamLeaf leaf,
    int nowMs,
    BoxConstraints constraints,
  ) {
    const totalDurationMs = 12000.0;
    final elapsed = (nowMs - leaf.createdAtMs).clamp(0, 14000);
    final progress = (elapsed / totalDurationMs).clamp(0.0, 1.0);

    final top = progress * (constraints.maxHeight - 48);
    final sway = 0.08 * sin(progress * 4 * pi);
    final leftFraction = (leaf.laneFraction + sway).clamp(0.05, 0.75);
    final left = leftFraction * (constraints.maxWidth - 130);

    double opacity = 1.0;
    if (progress < 0.1) {
      opacity = (progress / 0.1).clamp(0.0, 1.0);
    } else if (progress > 0.85) {
      opacity = ((1.0 - progress) / 0.15).clamp(0.0, 1.0);
    }

    return Positioned(
      top: top,
      left: left,
      child: Opacity(
        opacity: opacity,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 180),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: LogbookColors.panel.withValues(alpha: .92),
            borderRadius: BorderRadius.circular(LogbookRadii.large),
            border: Border.all(
              color: LogbookColors.positiveGreen.withValues(alpha: .8),
            ),
            boxShadow: [
              BoxShadow(
                color: LogbookColors.ink.withValues(alpha: .3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.eco_rounded, color: LogbookColors.positiveGreen, size: 16),
              const SizedBox(width: LogbookGaps.small),
              Flexible(
                child: Text(
                  leaf.thought,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeavesOnStreamContent(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.leavesOnStreamNote,
          style: TextStyle(
            color: LogbookColors.mint.withValues(alpha: .9),
            fontSize: LogbookFontSizes.textLarge,
            height: 1.4,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _leafThoughtCtrl,
                onSubmitted: (_) => _addLeafThought(),
                decoration: InputDecoration(
                  hintText: l10n.skills.leavesOnStreamHint,
                  hintStyle: TextStyle(
                    color: LogbookColors.muted,
                    fontStyle: FontStyle.italic,
                  ),
                  filled: true,
                  fillColor: LogbookColors.deepTeal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    borderSide: BorderSide(color: LogbookColors.panelLight),
                  ),
                ),
                style: TextStyle(color: LogbookColors.mint),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            IconButton(
              icon: Icon(Icons.send_rounded, color: LogbookColors.aqua),
              onPressed: _addLeafThought,
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.medium),
        Container(
          width: double.infinity,
          height: 280,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                LogbookColors.ink,
                LogbookColors.deepTeal,
                LogbookColors.panel,
                LogbookColors.ink,
              ],
            ),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: AnimatedBuilder(
            animation: _streamController!,
            builder: (context, child) {
              final nowMs = DateTime.now().millisecondsSinceEpoch;
              _activeStreamLeaves.removeWhere((l) => nowMs - l.createdAtMs > 14000);

              return LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _StreamWaterPainter(),
                        ),
                      ),
                      if (_activeStreamLeaves.isEmpty)
                        Center(
                          child: Text(
                            l10n.skills.leavesEmptyPrompt,
                            style: TextStyle(
                              color: LogbookColors.muted.withValues(alpha: .7),
                              fontSize: LogbookFontSizes.textMedium,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      for (final leaf in _activeStreamLeaves) ...[
                        _buildFloatingLeafWidget(leaf, nowMs, constraints),
                      ],
                    ],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Fallback Predefined
  // ---------------------------------------------------------------------------
  Widget _buildGenericPredefinedContent(AppLocalizations l10n) {
    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Text(
        widget.skill.localizedDescription(l10n),
        style: TextStyle(
          color: LogbookColors.mint,
          fontSize: LogbookFontSizes.textLarge,
          height: 1.45,
        ),
      ),
    );
  }
}

class _StreamWaterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = LogbookColors.aqua.withValues(alpha: .18)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path1 = Path()
      ..moveTo(size.width * 0.25, 0)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.5,
        size.width * 0.2,
        size.height,
      );
    canvas.drawPath(path1, paint);

    final path2 = Path()
      ..moveTo(size.width * 0.5, 0)
      ..quadraticBezierTo(
        size.width * 0.6,
        size.height * 0.5,
        size.width * 0.45,
        size.height,
      );
    canvas.drawPath(path2, paint);

    final path3 = Path()
      ..moveTo(size.width * 0.75, 0)
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.5,
        size.width * 0.7,
        size.height,
      );
    canvas.drawPath(path3, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

