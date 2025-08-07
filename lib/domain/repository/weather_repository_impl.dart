
import 'package:weather_bloc/domain/repository/weather_repository.dart';

import '../../data/data_source/weather_remote_data_source.dart';
import '../entities/weather_entities.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSourceImpl remoteDataSource;

  WeatherRepositoryImpl(this.remoteDataSource);

  @override
  Future<WeatherEntity> getCurrentWeather(String city) {
      return remoteDataSource.getCurrentWeather(city);
  }
}