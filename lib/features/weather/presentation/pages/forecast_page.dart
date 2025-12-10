import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/weather_provider.dart';

class ForecastPage extends StatelessWidget {
  const ForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final forecast = provider.forecast;

    return Scaffold(
      appBar: AppBar(title: const Text('5-Day Forecast')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: forecast == null
            ? const Center(
                child: Text('No forecast data. Search a city first.'),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'City: ${forecast.cityName}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: forecast.items.length,
                      itemBuilder: (context, index) {
                        final item = forecast.items[index];
                        return Card(
                          child: ListTile(
                            leading: const Icon(
                              Icons.calendar_today,
                              color: Colors.blue,
                            ),
                            title: Text(item.dateTime.toString()),
                            subtitle: Text(item.description),
                            trailing: Text(
                              '${item.temperature.toStringAsFixed(1)} °C',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
