class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://api.weatherapi.com/v1/current.json';

  // API Key
  static const String apiKey = '6f27a7b9512c4882a45162444252101';

  // Full URL
  static String buildUrl(String city) {
    return '$baseUrl?key=$apiKey&q=$city';
  }
}