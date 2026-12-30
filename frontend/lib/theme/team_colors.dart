import 'package:flutter/material.dart';

class TeamPalette{
  final Color primary;
  final Color secondary;
  final Color accent;


  const TeamPalette({
    required this.primary,
    required this.secondary,
    required this.accent,
  });
}

final Map<String, TeamPalette> teamColors = {
  "Ferrari": TeamPalette(
    primary: Colors.red,
    secondary: Colors.black,
    accent: Colors.yellow,
  ),
  "Mclaren": TeamPalette(
    primary: Colors.orange,
    secondary: Colors.black,
    accent: Colors.lightBlue
  ),
};