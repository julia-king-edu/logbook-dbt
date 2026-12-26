part of 'skill_guidance_sheet.dart';

extension _GuidanceMindfulnessExercises on _SkillGuidanceSheetState {
  String _formatDuration(Duration d) {
    final mins = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  Widget _buildWiseMindContent(AppLocalizations l10n) {
    final audioPath = _libraryState.wiseMindAudioPath;
    final audioName = _libraryState.wiseMindAudioName;
    final hasAudio = audioPath != null && audioPath.isNotEmpty;

    Future<void> pickAudio() async {
      try {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.audio,
          withData: false,
        );
        final file = result?.files.singleOrNull;
        if (file == null || file.path == null) return;

        final sourceFile = File(file.path!);
        if (!sourceFile.existsSync()) {
          if (mounted) {
            showAppSnackBar(
              context,
              l10n.skills.wiseMindAudioReadError,
            );
          }
          return;
        }

        // Copy into app documents so Android scoped storage / cache cleanup
        // cannot break playback or lose the file across app restarts.
        final docsDir = await getApplicationDocumentsDirectory();
        final ext = file.extension != null && file.extension!.isNotEmpty
            ? '.${file.extension}'
            : '.mp3';
        final localFile = File('${docsDir.path}/wise_mind_meditation$ext');
        if (sourceFile.path != localFile.path) {
          await sourceFile.copy(localFile.path);
        }

        _wiseMindLoadedPath = null;
        final updated = _libraryState.copyWith(
          wiseMindAudioPath: localFile.path,
          wiseMindAudioName: file.name,
        );
        _updateState(() {
          _libraryState = updated;
          _wiseMindPosition = Duration.zero;
          _wiseMindDuration = Duration.zero;
          _wiseMindPlaying = false;
        });
        await widget.onSave(updated);
        final loaded = await _loadWiseMindSource(localFile.path);
        if (!loaded && mounted) {
          showAppSnackBar(
            context,
            l10n.skills.wiseMindAudioLoadError,
          );
        }
      } catch (e) {
        if (mounted) {
          showAppSnackBar(
            context,
            l10n.skills.wiseMindAudioLoadError,
          );
        }
      }
    }

    Future<void> clearAudio() async {
      try {
        await _wiseMindPlayer?.stop();
      } catch (_) {}
      _wiseMindLoadedPath = null;
      final updated = _libraryState.copyWith(clearWiseMindAudio: true);
      _updateState(() {
        _libraryState = updated;
        _wiseMindPosition = Duration.zero;
        _wiseMindDuration = Duration.zero;
        _wiseMindPlaying = false;
      });
      await widget.onSave(updated);
    }

    Future<void> togglePlay() async {
      if (!hasAudio || _wiseMindPlayer == null || _wiseMindLoading) return;
      try {
        if (_wiseMindPlaying) {
          await _wiseMindPlayer!.pause();
        } else {
          final file = File(audioPath);
          if (!file.existsSync()) {
            if (mounted) {
              showAppSnackBar(
                context,
                l10n.skills.wiseMindAudioNotFound,
              );
            }
            return;
          }
          if (_wiseMindLoadedPath != file.path) {
            final loaded = await _loadWiseMindSource(file.path);
            if (!loaded) {
              if (mounted) {
                showAppSnackBar(
                  context,
                  l10n.skills.wiseMindAudioPlayError,
                );
              }
              return;
            }
          }
          await _wiseMindPlayer!.setVolume(_wiseMindVolume);
          await _wiseMindPlayer!.resume();
        }
      } catch (_) {
        if (mounted) {
          showAppSnackBar(
            context,
            l10n.skills.wiseMindAudioPlayError,
          );
        }
      }
    }

    Future<void> stopAudio() async {
      try {
        await _wiseMindPlayer?.stop();
      } catch (_) {}
      _updateState(() {
        _wiseMindPosition = Duration.zero;
        _wiseMindPlaying = false;
      });
    }

    final hasDuration = _wiseMindDuration > Duration.zero;
    final maxMs = hasDuration
        ? _wiseMindDuration.inMilliseconds.toDouble()
        : 1.0;
    final posMs = _wiseMindPosition.inMilliseconds
        .toDouble()
        .clamp(0.0, maxMs);

    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        children: [
          Icon(
            Icons.headphones_rounded,
            color: LogbookColors.aqua,
            size: 40,
          ),
          const SizedBox(height: LogbookGaps.small),
          if (!hasAudio) ...[
            Text(
              l10n.skills.wiseMindNoAudioSelected,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textMedium,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: LogbookGaps.medium),
            FilledButton.icon(
              onPressed: pickAudio,
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
              icon: const Icon(Icons.audio_file_rounded),
              label: Text(l10n.skills.wiseMindChooseAudio),
            ),
          ] else ...[
            Text(
              audioName ?? audioPath,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: LogbookColors.mint,
                fontSize: LogbookFontSizes.textMedium,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: LogbookColors.aqua,
                inactiveTrackColor: LogbookColors.panelLight,
                thumbColor: LogbookColors.aqua,
              ),
              child: Slider(
                value: posMs,
                min: 0.0,
                max: maxMs,
                onChanged: hasDuration
                    ? (v) async {
                        final target = Duration(milliseconds: v.round());
                        await _wiseMindPlayer?.seek(target);
                        if (mounted) {
                          _updateState(() => _wiseMindPosition = target);
                        }
                      }
                    : null,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(_wiseMindPosition),
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                Text(
                  _formatDuration(_wiseMindDuration),
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.small),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filledTonal(
                  onPressed: _wiseMindLoading ? null : stopAudio,
                  icon: const Icon(Icons.stop_rounded),
                ),
                const SizedBox(width: LogbookGaps.medium),
                FilledButton.icon(
                  onPressed: _wiseMindLoading ? null : togglePlay,
                  style: FilledButton.styleFrom(
                    backgroundColor: LogbookColors.aqua,
                    foregroundColor: LogbookColors.ink,
                  ),
                  icon: _wiseMindLoading
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: LogbookColors.ink,
                          ),
                        )
                      : Icon(
                          _wiseMindPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                        ),
                  label: Text(
                    _wiseMindPlaying
                        ? l10n.skills.wiseMindPause
                        : l10n.skills.wiseMindPlay,
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.small),
            Row(
              children: [
                Icon(
                  _wiseMindVolume <= 0.01
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  color: LogbookColors.muted,
                  size: 20,
                ),
                SizedBox(
                  width: 40,
                  child: Text(
                    '${(_wiseMindVolume * 100).round()}%',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: LogbookColors.aqua,
                      inactiveTrackColor: LogbookColors.panelLight,
                      thumbColor: LogbookColors.aqua,
                    ),
                    child: Slider(
                      value: _wiseMindVolume.clamp(0.0, 1.0),
                      min: 0.0,
                      max: 1.0,
                      onChanged: (v) async {
                        _updateState(() => _wiseMindVolume = v);
                        try {
                          await _wiseMindPlayer?.setVolume(v);
                        } catch (_) {}
                      },
                      onChangeEnd: (v) async {
                        final updated = _libraryState.copyWith(
                          wiseMindAudioVolume: v,
                        );
                        _libraryState = updated;
                        await widget.onSave(updated);
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.small),
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: pickAudio,
                  icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                  label: Text(l10n.skills.wiseMindChangeAudio),
                ),
                TextButton.icon(
                  onPressed: clearAudio,
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: Text(l10n.skills.wiseMindRemoveAudio),
                ),
              ],
            ),
          ],
        ],
      ),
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
                  fontSize: LogbookFontSizes.textMedium,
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
                        fontSize: LogbookFontSizes.textMedium,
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
                        fontSize: LogbookFontSizes.textMedium,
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < stations.length; i++) ...[
          Container(
            width: double.infinity,
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stations[i].$1,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stations[i].$2,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textMedium,
                    height: 1.4,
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

    final isDark = LogbookColors.brightness == Brightness.dark;
    final leafBg = Color.lerp(
      isDark ? const Color(0xFF174A3B) : const Color(0xFFE1F3EA),
      isDark ? LogbookColors.panel : LogbookColors.deepTeal,
      0.22,
    )!.withValues(alpha: .94);

    return Positioned(
      top: top,
      left: left,
      child: Opacity(
        opacity: opacity,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 180),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: leafBg,
            borderRadius: BorderRadius.circular(LogbookRadii.large),
            border: Border.all(
              color: LogbookColors.positiveGreen.withValues(alpha: .8),
            ),
            boxShadow: [
              BoxShadow(
                color: LogbookColors.ink.withValues(alpha: .25),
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
                    fontSize: LogbookFontSizes.textMedium,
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
                    color: LogbookColors.muted.withValues(
                      alpha: kHintTextOpacity,
                    ),
                    fontStyle: FontStyle.italic,
                  ),
                  filled: true,
                  fillColor: LogbookColors.editableFieldFill,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    borderSide: BorderSide(color: LogbookColors.panelLight),
                  ),
                  enabledBorder: OutlineInputBorder(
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
              colors: _streamGradientColors(),
            ),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: AnimatedBuilder(
            animation: _streamController!,
            builder: (context, child) {
              final nowMs = DateTime.now().millisecondsSinceEpoch;
              _activeStreamLeaves.removeWhere((l) => nowMs - l.createdAtMs > 14000);
              final isDark = LogbookColors.brightness == Brightness.dark;
              final promptColor = Color.lerp(
                isDark ? const Color(0xFF93C5D8) : const Color(0xFF2B6072),
                LogbookColors.muted,
                0.25,
              )!.withValues(alpha: .85);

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
                              color: promptColor,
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

  List<Color> _streamGradientColors() {
    final isDark = LogbookColors.brightness == Brightness.dark;
    if (isDark) {
      return [
        Color.lerp(const Color(0xFF041B26), LogbookColors.ink, 0.18)!,
        Color.lerp(const Color(0xFF093344), LogbookColors.deepTeal, 0.18)!,
        Color.lerp(const Color(0xFF0D465A), LogbookColors.panel, 0.18)!,
        Color.lerp(const Color(0xFF05212E), LogbookColors.ink, 0.18)!,
      ];
    }
    return [
      Color.lerp(const Color(0xFFD8EEF5), LogbookColors.ink, 0.18)!,
      Color.lerp(const Color(0xFFBEE3EE), LogbookColors.deepTeal, 0.18)!,
      Color.lerp(const Color(0xFFA7D8E8), LogbookColors.panel, 0.18)!,
      Color.lerp(const Color(0xFFCDEAF2), LogbookColors.ink, 0.18)!,
    ];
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
    final isDark = LogbookColors.brightness == Brightness.dark;
    final rippleColor = Color.lerp(
      isDark ? const Color(0xFF38BDF8) : const Color(0xFF0284C7),
      LogbookColors.aqua,
      0.25,
    )!;
    final paint = Paint()
      ..color = rippleColor.withValues(alpha: isDark ? .22 : .20)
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

