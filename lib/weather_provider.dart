import 'package:flutter/material.dart';
import 'package:weather/weather_model.dart';
import 'package:weather/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final Weatherservice weatherservice = Weatherservice();
  WeatherModel? weather;
  bool isLoading = false;
  int gradientIndex = 0;
  String? error;

  final List<List<Color>> gradients = [
    [Colors.blue, Colors.lightBlueAccent],
    [Colors.orange, Colors.deepOrange],
    [Colors.indigo, Colors.purple],
    [Colors.grey, Colors.blueGrey],
  ];
  List<Color> getGradient(String condition) {
    condition = condition.toLowerCase();

    if (condition.contains("rain")) {
      return [const Color(0xFF2C3E50), const Color(0xFF4CA1AF)];
    }

    if (condition.contains("cloud")) {
      return [const Color(0xFF757F9A), const Color(0xFFD7DDE8)];
    }

    if (condition.contains("clear")) {
      return [const Color(0xFFFFA17F), const Color(0xFF00223E)];
    }

    if (condition.contains("thunder")) {
      return [const Color(0xFF20002C), const Color(0xFFCBB4D4)];
    }

    if (condition.contains("mist") || condition.contains("fog") || condition.contains("haze")) {
      return [const Color(0xFF606C88), const Color(0xFF3F4C6B)];
    }

    return [const Color.fromARGB(255, 116, 167, 180), const Color(0xFF6DD5ED)];
  }

  List<Color> gradientColors = [Colors.blue, Colors.lightBlue];

  void updateGradient() {
    if (weather == null) return;

    gradientColors = getGradient(weather!.decription);
    notifyListeners();
  }

  void startGradientAnimation() {
    Future.delayed(const Duration(seconds: 4), () {
      gradientIndex = (gradientIndex + 1) % gradients.length;
      notifyListeners();

      startGradientAnimation(); // loop
    });
  }

  void setErrorGradient() {
    isLoading = false;
    gradientColors = [
      const Color(0xFF8B0000), // dark red
      const Color(0xFFFF4E50), // lighter red
    ];
  }

  Future<void> getweather(String city) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final data = await weatherservice.getCoordinates(city);
      weather = WeatherModel.fromJson(data);
      updateGradient();
    } catch (e) {
      print(e);
      weather = null;
      setErrorGradient();

      if (e.toString().contains("Failed to get coordinates")) {
        error = "City not found";
      } else {
        error = "Failed to fetch weather";
      }
      setErrorGradient();
    }
    isLoading = false;
    notifyListeners();
  }
}
