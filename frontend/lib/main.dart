import 'package:flutter/material.dart';
import 'widgets/dashboard_card.dart';
import 'theme/team_colors.dart';
import 'screens/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'services/calendar_service.dart';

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
  String selectedDriver = "Lando Norris";
  String selectedAppearance = "Dark";
  String selectedAccent = "Team Default";
  String selectedPreset = "Motorsport";
  bool setupComplete = false;

Future<void> loadPreferences() async {
  final prefs = await SharedPreferences.getInstance();
  final savedTeam = prefs.getString("selectedTeam");
  
  if (!mounted) return;

  setState(() {
    selectedTeam = teamColors.containsKey(savedTeam)
        ? savedTeam!
        : "McLaren";
    selectedDriver = prefs.getString("selectedDriver") ?? "Lando Norris";
    selectedAppearance = prefs.getString("selectedAppearance") ?? "Dark";
    selectedAccent = prefs.getString("selectedAccent") ?? "Team Default";
    selectedPreset = prefs.getString("selectedPreset") ?? "Motorsport";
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
    final palette = teamColors[selectedTeam] ?? teamColors["McLaren"]!;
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
          ? MyHomePage(
            title: 'FanF1 Dashboard',
            favoriteDriver: selectedDriver,
            preset: selectedPreset,
            )
          : OnboardingScreen(
              onTeamSelected: (team) {
          setState(() {
            selectedTeam = team;
          });
        },
        onDriverSelected: (driver) {
          setState(() {
            selectedDriver = driver;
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
        onPresetSelected: (preset) {
          setState(() {
            selectedPreset = preset;
          });
        }
      ),
      );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
    required this.title,
    required this.favoriteDriver,
    required this.preset
    });

  final String title;
  final String favoriteDriver;
  final String preset;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late Future<List<dynamic>> calendar;
  @override
  void initState() {
    super.initState();
    calendar = getCalendar(DateTime.now().year);
  }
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
             DashboardCard(
              title: "Favourite Driver",
              subtitle: widget.favoriteDriver,
            ),
            if (widget.preset != "Minimal")
              const DashboardCard(
                title: "Next Race",
                subtitle: "BritishGrand Prix",
              ),
            FutureBuilder<List<dynamic>>(
              future: calendar,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (snapshot.hasError) {
                  return Text("Calendar error: ${snapshot.error}");
                }
                final meetings = snapshot.data ?? [];

                return Text("${meetings.length} meetings loaded");
              },
            ),
          ],
        ),
      ),
    );
  }
}
