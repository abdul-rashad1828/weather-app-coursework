class ForecastItem {
  final DateTime dateTime;
  final double temperature;
  final String description;

  ForecastItem({
    required this.dateTime,
    required this.temperature,
    required this.description,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      dateTime: DateTime.parse(json['dt_txt'] as String),
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'] as String,
    );
  }
}

class ForecastResponse {
  final String cityName;
  final List<ForecastItem> items;

  ForecastResponse({
    required this.cityName,
    required this.items,
  });

  factory ForecastResponse.fromJson(Map<String, dynamic> json) {
    final cityName = json['city']['name'] as String;
    final List<dynamic> list = json['list'] as List<dynamic>;
    final items = list
        .map((e) => ForecastItem.fromJson(e as Map<String, dynamic>))
        .toList();

    return ForecastResponse(cityName: cityName, items: items);
  }
}
