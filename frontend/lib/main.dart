import 'package:flutter/material.dart';

import 'widgets/dashboard_card.dart';
import 'theme/team_colors.dart';
import 'screens/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String selectedTeam = "McLaren";
  String selectedAppearance = "Dark";
  String selectedAccent = "Team Default";
  bool setupComplete = false;

Future<void> loadPreferences() async {
  final prefs = await SharedPreferences.getInstance();
  final savedTeam = prefs.getString("selectedTeam");
  
  if (!mounted) return;

  setState(() {
    selectedTeam = teamColors.containsKey(savedTeam)
        ? savedTeam!
        : "McLaren";
    selectedAppearance = prefs.getString("selectedAppearance") ?? "Dark";
    selectedAccent = prefs.getString("selectedAccent") ?? "Team Default";
    setupComplete = prefs.getBool("setupComplete") ?? false;
  });
}
 
  @override
  void initState() {
    super.initState();
    loadPreferences();
  }
  
  @override
  Widget build(BuildContext context) {
    final palette = teamColors[selectedTeam] ?? teamColors["Mclaren"]!;
    final accentColor = switch (selectedAccent) {
      "Red" => Colors.red,
      "Blue" => Colors.blue,
      "Green" => Colors.green,
      "Purple" => Colors.purple,
      _=> palette.accent,
    };
    return MaterialApp(
      title: 'FanF1',
      themeMode: switch (selectedAppearance) {
        "Dark" => ThemeMode.dark,
        "Light" => ThemeMode.light,
        _ => ThemeMode.system,
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: palette.primary,
          secondary: accentColor,
          primary: palette.primary,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: palette.primary,
          secondary: accentColor,
          primary: palette.primary,
          brightness: Brightness.dark,
        ),
      ),
      home: setupComplete
          ? const MyHomePage(title: 'FanF1 Dashboard')
          : OnboardingScreen(
              onTeamSelected: (team) {
          setState(() {
            selectedTeam = team;
          });
        },
        onAppearanceSelected: (appearance) {
          setState(() {
            selectedAppearance = appearance;
          });
        },
        onAccentSelected: (accent) {
          setState(() { 
            selectedAccent = accent;
          });
        },
        onSetupComplete: () {
          setState(() {
            setupComplete = true;
          });
        },
      ),
      );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const DashboardCard(
              title: "Favourite Driver",
              subtitle: "Max Verstappen",
            ),
            const DashboardCard(
              title: "Next Race",
              subtitle: "British Grand Prix",
            ),
          ],
        ),
      ),
    );
  }
}
