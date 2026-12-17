import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/game_models.dart';
import '../settings/game_settings.dart';

class GameController extends ChangeNotifier {
  final _random = math.Random();
  final player = Fighter(
    position: const Offset(300, 220),
    color: GameSettings.player,
    radius: 18,
  );
  final List<Enemy> enemies = [];
  final Set<LogicalKeyboardKey> keys = {};
  GameStatus status = GameStatus.ready;
  Size arenaSize = const Size(600, 420);
  int score = 0;
  int wave = 1;
  bool attacking = false;
  double _attackTimer = 0;
  double _spawnTimer = 0;
  Timer? _ticker;
  Duration _lastTick = Duration.zero;

  double get health => player.health.clamp(0, GameSettings.maxHealth);
  int get enemiesRemaining => enemies.length;

  void setArenaSize(Size size) {
    arenaSize = size;
    player.position = Offset(
      player.position.dx.clamp(24, size.width - 24),
      player.position.dy.clamp(24, size.height - 24),
    );
  }

  void start() {
    status = GameStatus.playing;
    score = 0;
    wave = 1;
    player.health = GameSettings.maxHealth;
    player.position = Offset(arenaSize.width / 2, arenaSize.height / 2);
    enemies.clear();
    _spawnTimer = 0;
    _lastTick = Duration.zero;
    _ticker ??= Timer.periodic(const Duration(milliseconds: 16), _tick);
    notifyListeners();
  }

  void restart() => start();

  void setKey(LogicalKeyboardKey key, bool pressed) {
    if (pressed) {
      keys.add(key);
    } else {
      keys.remove(key);
    }
  }

  void attack() {
    if (status != GameStatus.playing || _attackTimer > 0) return;
    attacking = true;
    _attackTimer = GameSettings.attackCooldown;
    for (final enemy in List<Enemy>.from(enemies)) {
      if ((enemy.position - player.position).distance <= GameSettings.attackRange) {
        enemy.health -= 25;
        enemy.isHit = true;
        if (enemy.health <= 0) {
          enemies.remove(enemy);
          score += 10;
        }
      }
    }
    notifyListeners();
  }

  void _tick(Timer timer) {
    if (status != GameStatus.playing) return;
    final now = timer.tick == 1 ? Duration.zero : Duration(milliseconds: timer.tick * 16);
    final dt = _lastTick == Duration.zero ? 0.016 : (now - _lastTick).inMicroseconds / 1000000;
    _lastTick = now;
    _update(dt.clamp(0.0, 0.05));
  }

  void _update(double dt) {
    final direction = Offset(
      (keys.contains(LogicalKeyboardKey.keyD) ? 1 : 0) -
          (keys.contains(LogicalKeyboardKey.keyA) ? 1 : 0),
      (keys.contains(LogicalKeyboardKey.keyS) ? 1 : 0) -
          (keys.contains(LogicalKeyboardKey.keyW) ? 1 : 0),
    );
    final normalized = direction.distance == 0 ? direction : direction / direction.distance;
    player.position = Offset(
      (player.position.dx + normalized.dx * GameSettings.playerSpeed * dt).clamp(24, arenaSize.width - 24),
      (player.position.dy + normalized.dy * GameSettings.playerSpeed * dt).clamp(24, arenaSize.height - 24),
    );
    _attackTimer = math.max(0, _attackTimer - dt);
    attacking = _attackTimer > GameSettings.attackCooldown * 0.45;
    _spawnTimer -= dt;
    if (_spawnTimer <= 0) {
      final count = 1 + wave ~/ 3;
      for (var i = 0; i < count; i++) {
        enemies.add(Enemy(position: spawnAtEdge(arenaSize, _random), radius: 15));
      }
      _spawnTimer = math.max(0.65, 2.2 - wave * 0.08);
    }
    for (final enemy in enemies) {
      enemy.position = moveTowards(enemy.position, player.position, GameSettings.enemySpeed * dt);
      if ((enemy.position - player.position).distance < enemy.radius + player.radius + 2) {
        player.health -= GameSettings.enemyDamage * dt;
      }
      enemy.isHit = false;
    }
    wave = 1 + score ~/ 100;
    if (player.health <= 0) {
      player.health = 0;
      status = GameStatus.gameOver;
      keys.clear();
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
