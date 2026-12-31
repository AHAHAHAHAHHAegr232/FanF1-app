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
    primary: const Color.fromARGB(255, 232, 0, 32),
    secondary: const Color.fromARGB(255, 255, 255, 255),
    accent: const Color.fromARGB(255, 255, 242, 0),
  ),
  "McLaren": TeamPalette(
    primary: const Color.fromARGB(255, 255, 128, 0),
    secondary: const Color.fromARGB(255, 0, 0, 0),
    accent: const Color.fromARGB(255, 255, 255, 255),
  ),
  "Mercedes AMG": TeamPalette(
    primary: const Color.fromARGB(255, 192, 192, 192),
    secondary: const Color.fromARGB(255, 0, 0, 0),
    accent: const Color.fromARGB(255, 39, 244, 210),
  ),
  "Red Bull Racing": TeamPalette(
    primary: const Color.fromARGB(255, 4, 30, 66),
    secondary: const Color.fromARGB(255, 232, 0, 45),
    accent: const Color.fromARGB(255, 255, 242, 0),
  ),
  "Aston Martin": TeamPalette(
    primary: const Color.fromARGB(255, 0, 102, 94),
    secondary: const Color.fromARGB(255, 206, 220, 0),
    accent: const Color.fromARGB(255, 0, 0, 0),
  ),
  "Alpine": TeamPalette(
    primary: const Color.fromARGB(255, 0, 144, 255),
    secondary: const Color.fromARGB(255, 255, 135, 188),
    accent: const Color.fromARGB(255, 0, 0, 0),
  ),
  "Williams": TeamPalette(
    primary: const Color.fromARGB(255, 100, 196, 255),
    secondary: const Color.fromARGB(255, 4, 30, 66),
    accent: const Color.fromARGB(255, 255, 255, 255),
  ),
  "Racing Bulls": TeamPalette(
    primary: const Color.fromARGB(255, 255, 255, 255),
    secondary: const Color.fromARGB(255, 102, 146, 255),
    accent: const Color.fromARGB(255, 7, 11, 54),
  ),
  "Audi": TeamPalette(
    primary: const Color.fromARGB(255, 200, 206, 212),
    secondary: const Color.fromARGB(255, 245, 5, 55),
    accent: const Color.fromARGB(255, 0, 0, 0),
  ),
  "Haas": TeamPalette(
    primary: const Color.fromARGB(255, 255, 255, 255),
    secondary: const Color.fromARGB(255, 230, 0, 43),
    accent: const Color.fromARGB(255, 0, 0, 0),
  ),
  "Cadillac": TeamPalette(
    primary: const Color.fromARGB(255, 255, 255, 255),
    secondary: const Color.fromARGB(255, 0, 0, 0),
    accent: const Color.fromARGB(255, 192, 192, 192),
  ),
};