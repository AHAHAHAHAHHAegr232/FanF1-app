import 'package:flutter/material.dart'; 

class OnboardingScreen extends StatefulWidget{
  const OnboardingScreen ({super.key});


  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
 
}
class _OnboardingScreenState extends State<OnboardingScreen>{

  String selectedTeam = "Mclaren";
  String selectedDriver = "Lando Norris";

  final Map<String, List<String>> teamDrivers = {
    "Mclaren": ["Lando Norris", "Oscar Piastri"],
    "Ferrari": ["Charles Leclerc", "Lewis Hamilton"],
    "Mercedes": ["Kimi Antonelli", "George Russell"],
    "Williams": ["Alex Albon", "Carlos Sainz"],
  };
  
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text("FanF1 Setup"),
      ),
    body: Column(children: [
      Text("Welcome To FanF1"),
      Text("Personalize your Dashboard"),
      DropdownButton<String>(
        items: [
          const DropdownMenuItem(
            value: "Mclaren",
            child: Text("Mclaren"),
          ),
          const DropdownMenuItem(
            value: "Ferrari",
            child: Text("ferrari"),
          ),
          const DropdownMenuItem(
            value: "Mercedes",
            child: Text("Mercedes"),
          ),
          const DropdownMenuItem(
            value: "Williams",
            child: Text("Williams")
          ),
        ],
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
      Text("Personalize your Dashboard"),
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
    ],
    ),
  );
  }}
  