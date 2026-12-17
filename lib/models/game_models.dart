import 'dart:math' as math;

import 'package:flutter/material.dart';

enum GameStatus { ready, playing, gameOver }

class Fighter {
  Fighter({required this.position, required this.color, required this.radius});

  Offset position;
  final Color color;
  final double radius;
  double health = 100;
}

class Enemy {
  Enemy({required this.position, required this.radius}) : health = 25;

  Offset position;
  final double radius;
  double health;
  bool isHit = false;
}

Offset moveTowards(Offset from, Offset to, double distance) {
  final delta = to - from;
  final length = delta.distance;
  if (length == 0 || length <= distance) return to;
  return from + delta * (distance / length);
}

Offset spawnAtEdge(Size size, math.Random random) {
  final side = random.nextInt(4);
  switch (side) {
    case 0:
      return Offset(random.nextDouble() * size.width, -24);
    case 1:
      return Offset(size.width + 24, random.nextDouble() * size.height);
    case 2:
      return Offset(random.nextDouble() * size.width, size.height + 24);
    default:
      return Offset(-24, random.nextDouble() * size.height);
  }
}
