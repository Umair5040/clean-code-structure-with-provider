import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_class/view/home/widgets/home_loaded_widget.dart';
import 'package:provider_class/viewModel/weather/weather_state.dart';
import 'package:provider_class/viewModel/weather/weather_viewmodel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    log('Home widget called');
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<WeatherViewmodel>().getWeather(71.7016, 29.3885);
        },
      ),
      body: const Center(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(title: Text('Weather')),
            HomeLoadedWidget(),
          ],
        ),
      ),
    );
  }
}




/*
APPROACH WITH CONSUMER


  Consumer<WeatherViewmodel>(
              builder: (context, value, child) {
                if (value.state is LoadingWeatherState) {
                  return const SliverFillRemaining(
                    child: Center(child: CupertinoActivityIndicator()),
                  );
                } else if (value.state is LoadedWeatherState) {
                  var loaded = value.state as LoadedWeatherState;

                  var weatherModel = loaded.weatherResModel;

                  return SliverToBoxAdapter(
                    child: Column(
                      children: [
                        Text(weatherModel.name),
                        Text(weatherModel.main.temp.toString()),
                        Text(weatherModel.timezone.toString()),
                        Text(weatherModel.clouds.all.toString()),
                        Text(weatherModel.coord.lat.toString()),
                      ],
                    ),
                  );
                } else if (value.state is ErrorWeatherState) {
                  var loadedError = value.state as ErrorWeatherState;
                  var error = loadedError.message;
                  return SliverFillRemaining(child: Center(child: Text(error)));
                } else {
                  return SliverToBoxAdapter();
                }
              },
            ),


 */