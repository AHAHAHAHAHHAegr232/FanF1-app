import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  final ValueChanged<String> onTeamSelected;
  final ValueChanged<String> onAppearanceSelected;
  final ValueChanged<String> onAccentSelected;
  final VoidCallback onSetupComplete;

  const OnboardingScreen({
    super.key, 
    required this.onTeamSelected, 
    required this.onAppearanceSelected,
    required this.onAccentSelected,
    required this.onSetupComplete
    });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  String selectedTeam = "McLaren";
  String selectedDriver = "Lando Norris";
  String selectedAppearance = "Dark";
  String selectedAccent = "Team Default";
  String selectedPreset = "Motorsport";

  final Map<String, List<String>> teamDrivers = {
    "McLaren": ["Lando Norris", "Oscar Piastri"],
    "Ferrari": ["Charles Leclerc", "Lewis Hamilton"],
    "Mercedes AMG": ["Kimi Antonelli", "George Russell"],
    "Williams": ["Alex Albon", "Carlos Sainz"],
    "Red Bull Racing": ["Max Verstappen", "Isack Hadjar"],
    "Racing Bulls": ["Liam Lawson", "Arvid Lindblad"],
    "Alpine": ["Pierre Gasly", "Franco Colapinto"],
    "Haas": ["Oliver Bearman", "Rafael Câmara"],
    "Audi": ["Nico Hülkenberg", "Gabriel Bortoleto"],
    "Aston Martin": ["Fernando Alonso", "Lance Stroll"],
    "Cadillac": ["Sergio Pérez", "Valtteri Bottas"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("FanF1 Setup")),
      body: Column(
        children: [
          Text("Welcome To FanF1"),
          Text("Personalize your Dashboard"),
          DropdownButton<String>(
            items: teamDrivers.keys.map((team) {
              return DropdownMenuItem<String>(value: team, child: Text(team));
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedTeam = value;
                  selectedDriver = teamDrivers[value]!.first;
                });
              }
            },
            value: selectedTeam,
          ),
          DropdownButton<String>(
            value: selectedDriver,
            items: teamDrivers[selectedTeam]!.map((driver) {
              return DropdownMenuItem<String>(
                value: driver,
                child: Text(driver),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedDriver = value;
                });
              }
            },
          ),
          DropdownButton<String>(
            value: selectedAppearance,
            items: ["Dark", "Light", "System"].map((appearance) {
              return DropdownMenuItem<String>(
                value: appearance,
                child: Text(appearance),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedAppearance = value;
                });
              }
            },
          ),
          DropdownButton<String>(
            value: selectedAccent,
            items: ["Team Default", "Red", "Blue", "Green", "Purple"].map((
              colour,
            ) {
              return DropdownMenuItem<String>(
                value: colour,
                child: Text(colour),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedAccent = value;
                });
              }
            },
          ),
          DropdownButton<String>(
            value: selectedPreset,
            items: ["Motorsport", "Minimal", "Data-Heavy"].map((preset) {
              return DropdownMenuItem<String>(
                value: preset,
                child: Text(preset),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedPreset = value;
                });
              }
            },
          ),
          ElevatedButton(
            child: const Text("Create Dashboard"),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();

              await prefs.setString("selectedTeam", selectedTeam);
              await prefs.setString("selectedDriver", selectedDriver);
              await prefs.setString("selectedAppearance", selectedAppearance);
              await prefs.setString("selectedAccent", selectedAccent);
              await prefs.setString("SelectedPreset", selectedPreset);

              await prefs.setBool("SetupComplete", true);

              if (!mounted) return;

              widget.onTeamSelected(selectedTeam);
              widget.onAppearanceSelected(selectedAppearance);
              widget.onAccentSelected(selectedAccent);
              widget.onSetupComplete();
              debugPrint("Team: $selectedTeam");
              debugPrint("Driver: $selectedDriver");
              debugPrint("Appearance: $selectedAppearance");
              debugPrint("Accent: $selectedAccent");
              debugPrint("Preset:$selectedPreset");
            },
          ),
        ],
      ),
    );
  }
}
