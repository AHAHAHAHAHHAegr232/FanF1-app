import 'package:flutter/material.dart';

class DashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const DashboardCard({super.key, required this.title, required this.subtitle});
  
  @override
  Widget build(BuildContext context) {
    return Card(child: Padding(
          padding: const EdgeInsets.all(16),
            child: Column(children: [Text(title, style: Theme.of(context).textTheme.titleLarge,), SizedBox(height: 8), Text(subtitle, style: Theme.of(context).textTheme.bodyMedium,)])));
  }
}