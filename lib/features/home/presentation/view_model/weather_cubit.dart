import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/cache_helper.dart';
import '../../data/repositories/weather_repository.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherRepository weatherRepository;

  WeatherCubit({required this.weatherRepository}) : super(WeatherInitial());

  /// Fetches weather for cityName
  Future<void> getWeather(String cityName) async {
    if (cityName.trim().isEmpty) {
      emit(const WeatherError('Please enter the name of a city'));
      return;
    }

    emit(WeatherLoading());

    try {
      final weather = await weatherRepository.fetchWeather(cityName.trim());
      emit(WeatherLoaded(weather));

      await CacheHelper.saveWeather(cityName, weather);
    } on WeatherApiException catch (e) {
      final cached = await CacheHelper.getWeather(cityName);
      if (cached != null) {
        emit(WeatherLoaded(cached, isFromCache: true));
      } else {
        emit(WeatherError(e.message));
      }
    } catch (e) {
      emit(const WeatherError('Unexpected error occurred, please try again.'));
    }
  }

  /// Loads the last cached weather
  Future<void> loadCachedWeather() async {
    final cached = await CacheHelper.getLastWeather();
    if (cached != null) {
      emit(WeatherLoaded(cached, isFromCache: true));
    }
  }
}