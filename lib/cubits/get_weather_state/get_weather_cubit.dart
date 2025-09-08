import 'package:flutter_bloc/flutter_bloc.dart';
import '../../service/services.dart';
import 'get_weather_state.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  final WeatherService weatherService;

  GetWeatherCubit(this.weatherService) : super(NoWeatherState());

  Future<void> getWeather(String city) async {
    try {
      emit(WeatherLoadingState());
      final weather = await weatherService.getWeather(city);
      emit(WeatherLoadedState(weather));
    } catch (e) {
      emit(WeatherFailureState(e.toString()));
    }
  }
}
