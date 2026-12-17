import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../logic/game_controller.dart';

// Kept as a small, dependency-free overlay so desktop keyboard handling stays independent.
class TouchControls extends StatelessWidget {
  const TouchControls({required this.game, super.key});
  final GameController game;

  @override
  Widget build(BuildContext context) => Align(alignment: Alignment.bottomCenter, child: Padding(padding: const EdgeInsets.all(22), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    _pad(),
    GestureDetector(onTap: game.attack, child: _button(Icons.flash_on, 'ATTACK')),
  ])));

  Widget _pad() => SizedBox(width: 132, height: 100, child: Stack(children: [
    Positioned(left: 44, top: 0, child: _key(Icons.keyboard_arrow_up, LogicalKeyboardKey.keyW)),
    Positioned(left: 0, top: 38, child: _key(Icons.keyboard_arrow_left, LogicalKeyboardKey.keyA)),
    Positioned(left: 88, top: 38, child: _key(Icons.keyboard_arrow_right, LogicalKeyboardKey.keyD)),
    Positioned(left: 44, top: 66, child: _key(Icons.keyboard_arrow_down, LogicalKeyboardKey.keyS)),
  ]));

  Widget _key(IconData icon, LogicalKeyboardKey key) => GestureDetector(onTapDown: (_) => game.setKey(key, true), onTapUp: (_) => game.setKey(key, false), onTapCancel: () => game.setKey(key, false), child: _button(icon, ''));
  Widget _button(IconData icon, String label) => Container(width: 44, height: 36, decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(10)), child: Icon(icon, size: 22));
}

