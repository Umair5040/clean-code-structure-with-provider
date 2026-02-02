import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class EnvConstants {
  static String weatherAPiKey = dotenv.env['WEATHER_API_KEY'] ?? '';
}
