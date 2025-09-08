import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/get_weather_state/get_weather_cubit.dart';
import '../cubits/get_weather_state/get_weather_state.dart';
import '../service/services.dart';
import 'package:dio/dio.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key, required this.city});

  final String city;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetWeatherCubit(WeatherService(Dio()))..getWeather(city),
      child: Scaffold(
        appBar: AppBar(title: const Text("Weather App"), centerTitle: true),
        body: BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is WeatherLoadedState) {
              final weather = state.weatherModel;
              return Container(
                height: double.maxFinite,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.orange, Colors.yellow.shade200],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        weather.name,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        weather.updatedAt,
                        style: const TextStyle(fontSize: 20),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.network(weather.iconTemp, height: 90),
                          Column(
                            children: [
                              Text(
                                "${weather.temp} °C",
                                style: const TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                weather.text,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                "maxTemp : ${weather.mxTemp} °C",
                                style: const TextStyle(fontSize: 18),
                              ),
                              Text(
                                "minTemp : ${weather.mnTemp} °C",
                                style: const TextStyle(fontSize: 18),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            } else if (state is WeatherFailureState) {
              return Center(child: Text("Error: ${state.message}"));
            } else {
              return const Center(child: Text("Search for a city"));
            }
          },
        ),
      ),
    );
  }
}
