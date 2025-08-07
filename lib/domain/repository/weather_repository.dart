
import '../entities/weather_entities.dart';

abstract class WeatherRepository {
  Future<WeatherEntity> getCurrentWeather(String city);
}