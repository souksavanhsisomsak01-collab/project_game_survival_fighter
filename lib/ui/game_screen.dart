import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../logic/game_controller.dart';
import '../models/game_models.dart';
import '../settings/game_settings.dart';
import 'game_painter.dart';
import 'hud.dart';
import 'mobile_controls.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final game = GameController();

  @override
  void initState() {
    super.initState();
    game.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    game.removeListener(_refresh);
    game.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        game.setArenaSize(size);
        return Focus(
          autofocus: true,
          onKeyEvent: (node, event) {
            game.setKey(event.logicalKey, event is KeyDownEvent);
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.keyP) game.attack();
            return KeyEventResult.handled;
          },
          child: Stack(children: [
            Positioned.fill(child: CustomPaint(painter: GamePainter(game))),
            Hud(game: game),
            if (game.status == GameStatus.ready || game.status == GameStatus.gameOver) _overlay(),
            if (game.status == GameStatus.playing && constraints.maxWidth < 760) TouchControls(game: game),
          ]),
        );
      }),
    );
  }

  Widget _overlay() => Center(
        child: Card(
          color: GameSettings.panel.withValues(alpha: .96),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(game.status == GameStatus.gameOver ? 'GAME OVER' : 'SURVIVAL FIGHTER', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 2)),
              const SizedBox(height: 10),
              Text(game.status == GameStatus.gameOver ? 'Score: ${game.score}' : 'Survive the waves. WASD to move, E to attack.', textAlign: TextAlign.center),
              const SizedBox(height: 20),
              FilledButton.icon(onPressed: game.start, icon: const Icon(Icons.play_arrow), label: Text(game.status == GameStatus.gameOver ? 'PLAY AGAIN' : 'START GAME')),
            ]),
          ),
        ),
      );
}
