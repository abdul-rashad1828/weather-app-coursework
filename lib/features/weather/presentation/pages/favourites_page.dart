import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/weather_provider.dart';

class FavouritesPage extends StatelessWidget {
  const FavouritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final favourites = provider.favouriteCities;

    return Scaffold(
      appBar: AppBar(title: const Text('Favourite Cities')),
      body: favourites.isEmpty
          ? const Center(
              child: Text('No favourite cities yet.'),
            )
          : ListView.builder(
              itemCount: favourites.length,
              itemBuilder: (context, index) {
                final city = favourites[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                  child: ListTile(
                    leading: const Icon(Icons.location_city,
                        color: Colors.blue),
                    title: Text(city),
                    onTap: () {
                      provider.fetchWeatherByCity(city);
                      Navigator.pop(context); // go back to home
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        provider.removeFavourite(city);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
