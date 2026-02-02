import 'package:flutter/material.dart';
import 'package:provider_class/core/errors/failures/failure.dart';
import 'package:provider_class/repository/weather_repository.dart';
import 'package:provider_class/viewModel/weather/weather_state.dart';

class WeatherViewmodel extends ChangeNotifier {
  WeatherRepository weatherRepository;

  late WeatherState state;

  WeatherViewmodel({required this.weatherRepository}) {
    state = InitialWeatherState();
    notifyListeners();
  }

  Future<void> getWeather(double lon, double lat) async {
    try {
      state = LoadingWeatherState();
      notifyListeners();

      var data = await weatherRepository.getWeather(lon, lat);

      state = LoadedWeatherState(weatherResModel: data);
      notifyListeners();
    } on Failure catch (e) {
      state = ErrorWeatherState(message: e.message);
      notifyListeners();
    }
  }
}
