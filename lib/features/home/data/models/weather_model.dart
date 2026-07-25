/// Model for weather data from the API response.
class WeatherModel {
  final String cityName;
  final String country;
  final double temperature;
  final String description;
  final String iconUrl;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.description,
    required this.iconUrl,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final location = json['location'];
    final current = json['current'];
    final condition = current['condition'];

    return WeatherModel(
      cityName: location['name'] ?? '',
      country: location['country'] ?? '',
      temperature: (current['temp_c'] as num).toDouble(),
      description: condition['text'] ?? '',
      iconUrl: 'https:${condition['icon']}',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location': {
        'name': cityName,
        'country': country,
      },
      'current': {
        'temp_c': temperature,
        'condition': {
          'text': description,
          'icon': iconUrl.replaceFirst('https:', ''),
        },
      },
    };
  }
}