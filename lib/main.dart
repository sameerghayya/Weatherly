import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/home.dart';
import 'package:weather/weather_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) {
        final provider = WeatherProvider();
        provider.startGradientAnimation();
        return provider;
      },
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
