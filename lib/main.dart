import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:provider_class/core/dio/dio.dart';
import 'package:provider_class/repository/weather_repository.dart';
import 'package:provider_class/service/weather_service.dart';
import 'package:provider_class/view/home/home.dart';
import 'package:provider_class/viewModel/weather/weather_viewmodel.dart';

void main(List<String> args) async {
  await dotenv.load(fileName: '.env');

  runApp(
    MultiProvider(
      providers: [
        Provider<Dio>(create: (context) => DioClient().dio),

        Provider<WeatherService>(
          create: (context) => WeatherServiceImpl(dio: context.read<Dio>()),
        ),

        Provider<WeatherRepository>(
          create: (context) => WeatherRepositoryImpl(
            weatherService: context.read<WeatherService>(),
          ),
        ),

        ChangeNotifierProvider(
          create: (context) => WeatherViewmodel(
            weatherRepository: context.read<WeatherRepository>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const HomeScreen());
  }
}
