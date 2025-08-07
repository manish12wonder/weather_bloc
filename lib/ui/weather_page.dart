import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../bloc/weather_state.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cityController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Weather App (BLoC + Repo)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: const InputDecoration(
                labelText: 'Enter city name',
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final city = cityController.text;
                if (city.isNotEmpty) {
                  context.read<WeatherBloc>().add(FetchWeather(city));
                }
              },
              child: const Text('Fetch Weather'),
            ),
            const SizedBox(height: 20),
            BlocBuilder<WeatherBloc, WeatherState>(
              builder: (context, state) {
                if (state is WeatherInitial) {
                  return const Text('Enter a city to start');
                } else if (state is WeatherLoading) {
                  return const CircularProgressIndicator();
                } else if (state is WeatherLoaded) {
                  return Column(
                    children: [
                      Text(
                        state.weather.cityName,
                        style: const TextStyle(fontSize: 20),
                      ),
                      Text('${state.weather.temperature}°C'),
                      Text(state.weather.condition),
                    ],
                  );
                } else if (state is WeatherError) {
                  return Text(state.message);
                }
                return const SizedBox.shrink();
              },
            )
          ],
        ),
      ),
    );
  }
}
