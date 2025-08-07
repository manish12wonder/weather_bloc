import '../../domain/entities/weather_entities.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.cityName,
    required super.temperature,
    required super.condition
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
        cityName: json['location']['name'],
        temperature: json['current']['temp_c'],
        condition: json['current']['condition']['text']
    );
  }
}