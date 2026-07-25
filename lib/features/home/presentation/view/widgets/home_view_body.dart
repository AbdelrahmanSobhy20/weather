import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/services/cache_helper.dart';
import '../../../data/models/weather_model.dart';
import '../../view_model/weather_cubit.dart';
import '../../view_model/weather_state.dart';
import '../widgets/weather_sky_background.dart';
import '../widgets/weather_search_field.dart';
import '../widgets/weather_display_card.dart';
import '../widgets/weather_loading_widget.dart';
import '../widgets/weather_error_widget.dart';
import '../widgets/cached_cities_list.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final TextEditingController _cityController = TextEditingController();
  List<WeatherModel> _cachedCities = [];

  @override
  void initState() {
    super.initState();
    context.read<WeatherCubit>().loadCachedWeather();
    _refreshCachedCities();
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _refreshCachedCities() async {
    final cities = await CacheHelper.getAllCachedCities();
    if (mounted) {
      setState(() => _cachedCities = cities);
    }
  }

  void _onSearch([String? cityName]) {
    final city = cityName ?? _cityController.text;
    FocusManager.instance.primaryFocus?.unfocus();
    context.read<WeatherCubit>().getWeather(city);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherCubit, WeatherState>(
      listener: (context, state) {
        if (state is WeatherLoaded) {
          _cityController.clear();
          _refreshCachedCities();
        }
      },
      builder: (context, state) {
        final condition = state is WeatherLoaded ? state.weather.description : null;

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Scaffold(
            body: WeatherSkyBackground(
              condition: condition,
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth > 600;
                    final contentWidth = isWide ? 480.0 : constraints.maxWidth;

                    return Center(
                      child: SizedBox(
                        width: contentWidth,
                        height: constraints.maxHeight,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Weather',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 20),

                              WeatherSearchField(
                                controller: _cityController,
                                onSearch: () => _onSearch(),
                              ),
                              const SizedBox(height: 20),

                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 400),
                                child: _buildContent(state),
                              ),

                              const SizedBox(height: 20),

                              if (_cachedCities.isNotEmpty)
                                Expanded(
                                  child: CachedCitiesList(
                                    cities: _cachedCities,
                                    onCityTap: (cityName) {
                                      _cityController.text = cityName;
                                      _onSearch(cityName);
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(WeatherState state) {
    if (state is WeatherLoading) {
      return const Padding(
        key: ValueKey('loading'),
        padding: EdgeInsets.only(top: 20),
        child: WeatherLoadingWidget(),
      );
    } else if (state is WeatherLoaded) {
      return Padding(
        key: const ValueKey('loaded'),
        padding: EdgeInsets.zero,
        child: WeatherDisplayCard(
          weather: state.weather,
          isFromCache: state.isFromCache,
        ),
      );
    } else if (state is WeatherError) {
      return Padding(
        key: const ValueKey('error'),
        padding: const EdgeInsets.only(top: 20),
        child: WeatherErrorWidget(message: state.message),
      );
    }
    return const SizedBox.shrink(key: ValueKey('initial'));
  }
}