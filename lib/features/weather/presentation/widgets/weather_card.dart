import 'package:flutter/material.dart';

import '../../data/models/weather_response.dart';

class WeatherCard extends StatelessWidget {
  final WeatherResponse weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              weather.cityName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.thermostat, size: 32, color: Colors.orange),
                const SizedBox(width: 8),
                Text(
                  '${weather.temperature.toStringAsFixed(1)} °C',
                  style: const TextStyle(fontSize: 32),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              weather.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text('Humidity: ${weather.humidity}%'),
            Text('Wind: ${weather.windSpeed} m/s'),
          ],
        ),
      ),
    );
  }
}
