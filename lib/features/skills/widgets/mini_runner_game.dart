import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/app_localizations_extras.dart';

class MiniRunnerGame extends StatefulWidget {
  const MiniRunnerGame({
    super.key,
    required this.l10n,
    required this.initialHighScore,
    required this.onNewHighScore,
  });

  final AppLocalizations l10n;
  final int initialHighScore;
  final Future<void> Function(int newHighScore) onNewHighScore;

  @override
  State<MiniRunnerGame> createState() => MiniRunnerGameState();
}

class MiniRunnerGameState extends State<MiniRunnerGame> {
  final Random _rng = Random();
  Timer? _loop;
  bool _running = false;
  bool _gameOver = false;
  double _playerY = 0; // 0 = ground, > 0 = height in px
  double _velY = 0;
  double _obstacleX = 1.05; // normalized across width (can spawn >1.0 for random gaps)
  double _obstacleSpeed = 0.022;
  int _score = 0;
  late int _highScore = widget.initialHighScore;
  Size _playSize = const Size(300, 130);

  @override
  void dispose() {
    _loop?.cancel();
    super.dispose();
  }

  void _startOrJump() {
    if (!_running || _gameOver) {
      _loop?.cancel();
      setState(() {
        _running = true;
        _gameOver = false;
        _playerY = 0;
        _velY = 0;
        _obstacleX = 1.05 + _rng.nextDouble() * 0.45;
        _obstacleSpeed = 0.018 + _rng.nextDouble() * 0.010;
        _score = 0;
      });
      _loop = Timer.periodic(const Duration(milliseconds: 24), (_) {
        if (!mounted) return;
        bool reachedNewBest = false;
        setState(() {
          // Physics
          _playerY += _velY;
          _velY -= 1.15;
          if (_playerY <= 0) {
            _playerY = 0;
            _velY = 0;
          }

          // Obstacle movement with randomized gaps & speed per block
          _obstacleX -= _obstacleSpeed;
          if (_obstacleX < -0.08) {
            _obstacleX = 1.02 + _rng.nextDouble() * 0.90;
            _obstacleSpeed = 0.017 + _rng.nextDouble() * 0.012;
            _score++;
            if (_score > _highScore) {
              _highScore = _score;
              reachedNewBest = true;
            }
          }

          // Exact visual hitbox collision check
          final pRect = _MiniRunnerPainter.playerRect(_playSize, _playerY);
          final oRect = _MiniRunnerPainter.obstacleRect(_playSize, _obstacleX);
          if (pRect.overlaps(oRect)) {
            _gameOver = true;
            _running = false;
            _loop?.cancel();
          }
        });
        if (reachedNewBest) {
          widget.onNewHighScore(_highScore);
        }
      });
      return;
    }

    if (_playerY <= 1) {
      setState(() {
        _velY = 12.5;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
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
              Icon(Icons.videogame_asset_rounded, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.skills.distractionGameModeTitle,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textLarge,
                  ),
                ),
              ),
              Text(
                l10n.skills.distractionGameScore(_score),
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          Container(
            height: 130,
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: LogbookColors.panel,
              borderRadius: BorderRadius.circular(LogbookRadii.small),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: LayoutBuilder(
                builder: (context, constraints) {
                  _playSize = Size(constraints.maxWidth, constraints.maxHeight);
                  return Stack(
                    children: [
                      CustomPaint(
                        size: Size.infinite,
                        painter: _MiniRunnerPainter(
                          playerY: _playerY,
                          obstacleX: _obstacleX,
                        ),
                      ),
                      if (!_running)
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: LogbookColors.ink.withValues(alpha: .82),
                              borderRadius: BorderRadius.circular(
                                LogbookRadii.small,
                              ),
                            ),
                            child: Text(
                              _gameOver
                                  ? l10n.skills.distractionGameOver(_score)
                                  : l10n.skills.distractionGameStart,
                              style: TextStyle(
                                color: _gameOver
                                    ? LogbookColors.coral
                                    : LogbookColors.aqua,
                                fontWeight: FontWeight.w700,
                                fontSize: LogbookFontSizes.textSmall,
                              ),
                            ),
                          ),
                        ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          SizedBox(
            height: 64,
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _startOrJump,
              icon: Icon(
                _running
                    ? Icons.arrow_upward_rounded
                    : (_gameOver
                        ? Icons.refresh_rounded
                        : Icons.play_arrow_rounded),
              ),
              label: Text(
                _running
                    ? l10n.skills.distractionGameJump
                    : (_gameOver
                        ? l10n.skills.distractionGameRestart
                        : l10n.skills.distractionGameStart),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.skills.distractionGameHint,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
              ),
              Text(
                l10n.skills.distractionGameBest(_highScore),
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textTiny,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniRunnerPainter extends CustomPainter {
  const _MiniRunnerPainter({
    required this.playerY,
    required this.obstacleX,
  });

  final double playerY;
  final double obstacleX;

  static Rect playerRect(Size size, double playerY) {
    final groundY = size.height - 22;
    return Rect.fromLTWH(size.width * 0.14, groundY - 24 - playerY, 22, 24);
  }

  static Rect obstacleRect(Size size, double obstacleX) {
    final groundY = size.height - 22;
    return Rect.fromLTWH(size.width * obstacleX, groundY - 26, 16, 26);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height - 22;
    final groundPaint = Paint()
      ..color = LogbookColors.panelLight
      ..strokeWidth = 2;
    canvas.drawLine(Offset(0, groundY), Offset(size.width, groundY), groundPaint);

    // Player
    final pRect = RRect.fromRectAndRadius(
      playerRect(size, playerY),
      const Radius.circular(4),
    );
    canvas.drawRRect(pRect, Paint()..color = LogbookColors.aqua);

    // Obstacle
    final oRect = RRect.fromRectAndRadius(
      obstacleRect(size, obstacleX),
      const Radius.circular(3),
    );
    canvas.drawRRect(oRect, Paint()..color = LogbookColors.coral);
  }

  @override
  bool shouldRepaint(covariant _MiniRunnerPainter oldDelegate) =>
      oldDelegate.playerY != playerY || oldDelegate.obstacleX != obstacleX;
}
