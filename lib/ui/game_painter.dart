import 'package:flutter/material.dart';

import '../logic/game_controller.dart';
import '../settings/game_settings.dart';

class GamePainter extends CustomPainter {
  GamePainter(this.game);
  final GameController game;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = GameSettings.arena);
    final grid = Paint()..color = Colors.white.withValues(alpha: 0.035)..strokeWidth = 1;
    for (var x = 0.0; x < size.width; x += 32) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var y = 0.0; y < size.height; y += 32) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    for (final enemy in game.enemies) {
      final paint = Paint()..color = enemy.isHit ? Colors.white : GameSettings.enemy;
      canvas.drawCircle(enemy.position, enemy.radius, paint);
      canvas.drawCircle(enemy.position, enemy.radius + 4, Paint()..color = GameSettings.enemy.withValues(alpha: .15)..style = PaintingStyle.stroke);
    }
    final playerPaint = Paint()..color = game.player.color;
    canvas.drawCircle(game.player.position, game.player.radius, playerPaint);
    canvas.drawCircle(game.player.position, game.player.radius - 7, Paint()..color = GameSettings.arena);
    if (game.attacking) {
      canvas.drawCircle(game.player.position, GameSettings.attackRange, Paint()..color = GameSettings.accent.withValues(alpha: .18)..style = PaintingStyle.stroke..strokeWidth = 5);
    }
  }

  @override
  bool shouldRepaint(covariant GamePainter oldDelegate) => true;
}
