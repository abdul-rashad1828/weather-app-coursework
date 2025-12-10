import 'package:geolocator/geolocator.dart';

import '../../../core/api_client.dart';
import '../../../core/constants.dart';
import 'models/weather_response.dart';
import 'models/forecast_response.dart';
class WeatherApiService {
  final ApiClient _client;

  WeatherApiService(this._client);

  Future<WeatherResponse> getWeatherByCity(String city) async {
    final json = await _client.get(
      AppConstants.baseWeatherUrl,
      queryParams: {
        'q': city,
        'appid': AppConstants.openWeatherApiKey,
        'units': AppConstants.tempUnit,
      },
    );
    return WeatherResponse.fromJson(json);
  }

  Future<WeatherResponse> getWeatherByLocation(
      double lat, double lon) async {
    final json = await _client.get(
      AppConstants.baseWeatherUrl,
      queryParams: {
        'lat': lat.toString(),
        'lon': lon.toString(),
        'appid': AppConstants.openWeatherApiKey,
        'units': AppConstants.tempUnit,
      },
    );
    return WeatherResponse.fromJson(json);
  }

  Future<ForecastResponse> getForecastByCity(String city) async {
    final json = await _client.get(
      AppConstants.baseForecastUrl,
      queryParams: {
        'q': city,
        'appid': AppConstants.openWeatherApiKey,
        'units': AppConstants.tempUnit,
      },
    );
    return ForecastResponse.fromJson(json);
  }

  Future<Position> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission permanently denied.');
    }

    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
