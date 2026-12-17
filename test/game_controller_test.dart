import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:survival_fighter/logic/game_controller.dart';
import 'package:survival_fighter/models/game_models.dart';

void main() {
  test('start resets the game state', () {
    final game = GameController()..setArenaSize(const Size(800, 500));
    game.start();
    expect(game.status, GameStatus.playing);
    expect(game.health, 100);
    expect(game.score, 0);
    game.dispose();
  });
}
