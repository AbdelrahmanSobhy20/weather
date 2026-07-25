import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_task/features/home/presentation/view/widgets/home_view_body.dart';

import '../../data/repositories/weather_repository.dart';
import '../view_model/weather_cubit.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_) => WeatherCubit(weatherRepository: WeatherRepository()),
        child: HomeViewBody(),
      ),
    );
  }
}
