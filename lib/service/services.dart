import 'package:dio/dio.dart';
import '../models/weather_model.dart';

class WeatherService {
  final Dio dio;

  WeatherService(this.dio);

  Future<WeatherModel> getWeather(String city) async {
    try {
      final response = await dio.get(
        "http://api.weatherapi.com/v1/forecast.json",
        queryParameters: {
          'key': '1819d257840e402f984151852252103',
          'q': city,
        },
      );

      return WeatherModel.fromJson(response.data);
    } catch (e) {
      throw Exception("Failed to load weather: $e");
    }
  }
}
