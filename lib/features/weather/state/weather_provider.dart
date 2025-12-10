import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models/weather_response.dart';
import '../data/models/forecast_response.dart';
import '../data/weather_api_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherApiService _api;

  WeatherProvider(this._api);

  WeatherResponse? currentWeather;
  ForecastResponse? forecast;
  bool isLoading = false;
  String? errorMessage;

  List<String> favouriteCities = [];
  String? alertMessage; 

  Future<void> loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    favouriteCities = prefs.getStringList('favourites') ?? [];
    notifyListeners();
  }

  Future<void> _saveFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favourites', favouriteCities);
  }

  Future<void> fetchWeatherByCity(String city) async {
    try {
      isLoading = true;
      errorMessage = null;
      alertMessage = null;
      notifyListeners();

      currentWeather = await _api.getWeatherByCity(city);
      await fetchForecast(city);
      _checkForAlerts();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchWeatherByCurrentLocation() async {
    try {
      isLoading = true;
      errorMessage = null;
      alertMessage = null;
      notifyListeners();

      final pos = await _api.getCurrentPosition();
      currentWeather =
          await _api.getWeatherByLocation(pos.latitude, pos.longitude);

      if (currentWeather != null) {
        await fetchForecast(currentWeather!.cityName);
      }
      _checkForAlerts();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchForecast(String city) async {
    try {
      forecast = await _api.getForecastByCity(city);
    } catch (e) {
      errorMessage = 'Forecast error: $e';
    }
  }

  void addFavourite(String city) {
    if (!favouriteCities.contains(city)) {
      favouriteCities.add(city);
      _saveFavourites();
      notifyListeners();
    }
  }

  void removeFavourite(String city) {
    favouriteCities.remove(city);
    _saveFavourites();
    notifyListeners();
  }

  void _checkForAlerts() {
    if (currentWeather == null) return;
    final temp = currentWeather!.temperature;

    if (temp > 35) {
      alertMessage = 'Heat alert! Temperature is above 35°C.';
    } else if (temp < 10) {
      alertMessage = 'Cold alert! Temperature is below 10°C.';
    } else {
      alertMessage = null;
    }
  }
}
