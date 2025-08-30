import 'dart:developer';

import 'package:dio/dio.dart';
import '../models/weather_model.dart';

class WeatherService {
  final Dio dio;
  String baseUrl = 'http://api.weatherapi.com/v1';
  String apiKey = '8b9ccc7acb584b3b9a9123828250807';

  WeatherService({required this.dio});

  Future<WeatherModel> getWeather({required String city}) async {
    try {
      final response = await dio.get(
          '$baseUrl/forecast.json?key=$apiKey&q=$city&days=1&aqi=no&alerts=no#');
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      

      return weatherModel;
    } on DioException catch (e) {
      final String errorMsg =
          e.response?.data['error']['message'] ?? 'Unknown error';

      throw Exception(errorMsg);
    } catch (e) {
      log(e.toString());
      throw Exception('Unknown error');
    }
  }
}
