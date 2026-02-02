import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:provider_class/viewModel/weather/weather_state.dart';
import 'package:provider_class/viewModel/weather/weather_viewmodel.dart';

class HomeLoadedWidget extends StatelessWidget {
  const HomeLoadedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var value = context.watch<WeatherViewmodel>();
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
  }
}
