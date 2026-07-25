import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/home/data/models/weather_model.dart';

/// Handles caching the last fetched weather data

class CacheHelper {
  static const String _weatherCacheKey = 'weather_cache_map';
  static const String _lastCityKey = 'last_searched_city';

  /// Saves weather under a normalized key for cityName
  static Future<void> saveWeather(String cityName, WeatherModel weather) async {
    final prefs = await SharedPreferences.getInstance();
    final cacheMap = await _getCacheMap(prefs);

    final key = _normalize(cityName);
    cacheMap[key] = weather.toJson();

    await prefs.setString(_weatherCacheKey, jsonEncode(cacheMap));
    await prefs.setString(_lastCityKey, key);
  }

  static Future<WeatherModel?> getWeather(String cityName) async {
    final prefs = await SharedPreferences.getInstance();
    final cacheMap = await _getCacheMap(prefs);

    final data = cacheMap[_normalize(cityName)];
    if (data == null) return null;

    try {
      return WeatherModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  static Future<WeatherModel?> getLastWeather() async {
    final prefs = await SharedPreferences.getInstance();
    final lastCity = prefs.getString(_lastCityKey);
    if (lastCity == null) return null;
    return getWeather(lastCity);
  }

  /// Returns all cached weather entries as a list
  static Future<List<WeatherModel>> getAllCachedCities() async {
    final prefs = await SharedPreferences.getInstance();
    final cacheMap = await _getCacheMap(prefs);

    final List<WeatherModel> result = [];
    for (final entry in cacheMap.values) {
      try {
        result.add(WeatherModel.fromJson(entry as Map<String, dynamic>));
      } catch (e) {
        continue;
      }
    }
    return result;
  }

  static Future<Map<String, dynamic>> _getCacheMap(SharedPreferences prefs) async {
    final jsonString = prefs.getString(_weatherCacheKey);
    if (jsonString == null) return {};

    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return {};
    }
  }
  static String _normalize(String cityName) => cityName.trim().toLowerCase();


}