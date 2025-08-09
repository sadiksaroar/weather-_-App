import 'package:flutter/material.dart';
import 'package:weather/model/weather_model.dart';
import 'package:weather/service/api_service.dart';
import 'package:weather/ui/componnts/todays_weather.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ApiService apiService = ApiService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter Weathere App")),

      body: SafeArea(
        child: FutureBuilder(
          future: apiService.getWeatherData("Dhaka"),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              WeatherModel? weatherModel = snapshot.data;

              return TodaysWeather(weatherModel: weatherModel);
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error has proceers"));
            }
            return Center(child: CircleAvatar());
          },
        ),
      ),
    );
  }
}
