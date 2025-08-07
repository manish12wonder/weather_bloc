import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather_model.dart';

class WeatherRemoteDataSourceImpl {
  final String apiKey = "2b914430ba5c4e19aa050335250708";

  Future<WeatherModel> getCurrentWeather(String city) async{
    final response = await http.get(
        Uri.parse('http://api.weatherapi.com/v1/current.json?key=$apiKey&q=$city')
    );

    if(response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      return WeatherModel.fromJson(jsonBody);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}