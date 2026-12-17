import 'package:flutter/material.dart';

import '../logic/game_controller.dart';
import '../settings/game_settings.dart';

class Hud extends StatelessWidget {
  const Hud({required this.game, super.key});
  final GameController game;

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Padding(padding: const EdgeInsets.all(16), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('SURVIVAL FIGHTER', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        const SizedBox(height: 8),
        SizedBox(width: 180, child: LinearProgressIndicator(value: game.health / GameSettings.maxHealth, minHeight: 8, color: GameSettings.player, backgroundColor: Colors.white12)),
        const SizedBox(height: 4),
        Text('HP ${game.health.toInt()} / ${GameSettings.maxHealth.toInt()}', style: const TextStyle(fontSize: 11)),
      ])),
      _stat('SCORE', '${game.score}'), const SizedBox(width: 18), _stat('WAVE', '${game.wave}'),
    ])));
  }

  Widget _stat(String label, String value) => Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(label, style: const TextStyle(fontSize: 10, color: Colors.white54)), Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: GameSettings.accent))]);
}
