import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather/get_weather_states.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(WeatherInitialState());
  String? condition;
  Future<void> getWeather({required String cityName}) async {
    try {
      emit(WeatherLoadingState()); // 🔥 تبعت loading هنا
      WeatherModel weatherModel =
          await WeatherService(dio: Dio()).getWeather(city: cityName);
      condition = weatherModel.condition;
      emit(WeatherLoadedState(weatherModel: weatherModel));
    } catch (e) {
      emit(WeatherFailureState());
    }
  }
}
