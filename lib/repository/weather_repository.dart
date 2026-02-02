import 'package:dio/dio.dart';
import 'package:provider_class/core/errors/exceptions/dio_exceptions.dart';
import 'package:provider_class/core/errors/failures/failure.dart';
import 'package:provider_class/model/weather_model.dart';
import 'package:provider_class/service/weather_service.dart';

abstract class WeatherRepository {
  Future<WeatherResponseModel> getWeather(double lon, double lat);
}

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherService weatherService;

  const WeatherRepositoryImpl({required this.weatherService});

  @override
  Future<WeatherResponseModel> getWeather(double lon, double lat) async {
    try {
      // throw Exception('FUCK YOU');

      return await weatherService.getWeather(lat: lat, lon: lon);
    } on DioException catch (e) {
      var excep = DioExceptionHandeler.getMessage(e);

      throw ApiFailure(message: excep);
    } catch (e) {
      throw RandomFailure(message: e.toString());
    }
  }
}
