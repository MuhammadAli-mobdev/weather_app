import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather/get_weather_states.dart';
import 'package:weather_app/views/search_view.dart';
// ignore: unused_import
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => SearchView()));
                },
                icon: const Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 26,
                )),
            const SizedBox(
              width: 10,
            )
          ],
          // //backgroundColor: const Color(0xff2b9bee),
          title: const Text(
            'Weather App',
            style: TextStyle(
                //// color: Colors.white,
                ),
          ),
        ),
        body: BlocBuilder<GetWeatherCubit, WeatherState>(
            builder: (context, state) {
          if (state is WeatherInitialState) {
            return const NoWeatherBody();
          } else if (state is WeatherLoadedState) {
            return WeatherInfoBody(weatherModel: state.weatherModel);
          } else if (state is WeatherLoadingState) {
            return const Center(
                child: CircularProgressIndicator()); // 🔄 التحميل
          } else {
            return const Text('There was an error, Pls try again later');
          }
        }));
  }
}
