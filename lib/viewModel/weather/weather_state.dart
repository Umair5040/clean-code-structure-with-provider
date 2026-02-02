import 'package:provider_class/model/weather_model.dart';

sealed class WeatherState {
  const WeatherState();
}

class InitialWeatherState extends WeatherState {
  const InitialWeatherState();
}

class LoadingWeatherState extends WeatherState {
  const LoadingWeatherState();
}

class LoadedWeatherState extends WeatherState {
  final WeatherResponseModel weatherResModel;
  const LoadedWeatherState({required this.weatherResModel});
}

class ErrorWeatherState extends WeatherState {
  final String message;
  const ErrorWeatherState({required this.message});
}
