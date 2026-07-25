import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../models/weather_model.dart';

/// Repository responsible for all weather-related network calls.
class WeatherRepository {
  Future<WeatherModel> fetchWeather(String cityName) async {
    final url = Uri.parse(ApiConstants.buildUrl(cityName));

    try {
      final response = await http.get(url);
      final decoded = jsonDecode(response.body);

      if (response.statusCode != 200) {
        final errorMessage = decoded['error'] != null
            ? decoded['error']['message'] ?? 'Unexpected error occurred'
            : 'Unexpected error occurred';
        throw WeatherApiException(errorMessage);
      }

      return WeatherModel.fromJson(decoded);
    } on WeatherApiException {
      rethrow;
    } catch (e) {
      throw WeatherApiException(
        'Connection failed. Please try again later.',
      );
    }
  }
}


class WeatherApiException implements Exception {
  final String message;
  WeatherApiException(this.message);

  @override
  String toString() => message;
}