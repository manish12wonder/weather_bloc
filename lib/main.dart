// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/weather_bloc.dart';
import 'data/data_source/weather_remote_data_source.dart';
import 'domain/repository/weather_repository.dart';
import 'domain/repository/weather_repository_impl.dart';
import 'ui/weather_page.dart';

void main() {
  final apiService = WeatherRemoteDataSourceImpl();
  final WeatherRepository repository = WeatherRepositoryImpl(apiService);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final WeatherRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather BLoC App',
      home: BlocProvider(
        create: (_) => WeatherBloc(repository),
        child: const WeatherPage(),
      ),
    );
  }
}
