import 'package:flutter/material.dart';

import 'settings/game_settings.dart';
import 'ui/game_screen.dart';

class SurvivalFighterApp extends StatelessWidget {
  const SurvivalFighterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: GameSettings.title,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
            scaffoldBackgroundColor: GameSettings.background,
            colorScheme: ColorScheme.fromSeed(
              seedColor: GameSettings.accent,
              brightness: Brightness.dark,
            ),
          ),
      home: const GameScreen(),
    );
  }
}
