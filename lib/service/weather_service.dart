import 'package:dio/dio.dart';
import 'package:provider_class/core/constants/env_constants.dart';
import 'package:provider_class/model/weather_model.dart';

abstract class WeatherService {
  Future<WeatherResponseModel> getWeather({
    required double lat,
    required double lon,
  });
}

class WeatherServiceImpl implements WeatherService {
  final Dio dio;

  const WeatherServiceImpl({required this.dio});

  @override
  Future<WeatherResponseModel> getWeather({
    required double lat,
    required double lon,
  }) async {
    var responce = await dio.get(
      '/weather?lat=$lat&lon=$lon&appid=${EnvConstants.weatherAPiKey}',
    );

    Map<String, dynamic> data = responce.data;

    return WeatherResponseModel.fromJson(data);
  }
}
