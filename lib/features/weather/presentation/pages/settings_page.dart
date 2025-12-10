import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            Icon(Icons.cloud, size: 80, color: Colors.blue),
            SizedBox(height: 10),
            Text(
              'Weather App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Built using Flutter, Provider state management\n'
              'and OpenWeatherMap API.\n\n'
              'Architecture: Feature-based layered\n'
              'State Management: Provider\n'
              'Version: 1.0.0',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
