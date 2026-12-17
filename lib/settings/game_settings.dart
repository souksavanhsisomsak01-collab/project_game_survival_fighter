import 'package:flutter/material.dart';

abstract final class GameSettings {
  static const title = 'Survival Fighter';
  static const background = Color(0xFF080C18);
  static const arena = Color(0xFF111A2D);
  static const panel = Color(0xFF17223A);
  static const accent = Color(0xFFFFB547);
  static const player = Color(0xFF55D6BE);
  static const enemy = Color(0xFFFF617A);
  static const maxHealth = 100.0;
  static const playerSpeed = 260.0;
  static const attackRange = 92.0;
  static const attackCooldown = 0.42;
  static const enemySpeed = 48.0;
  static const enemyDamage = 8.0;
}
