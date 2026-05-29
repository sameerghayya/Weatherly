String getWeatherAnimation(String condition) {
  condition = condition.toLowerCase();

  if (condition.contains("rain")) {
    return "assets/lottie/rainy.json";
  }
  if (condition.contains("cloud")) {
    return "assets/lottie/cloudy.json";
  }
  if (condition.contains("snow")) {
    return "assets/lottie/snowy.json";
  }
  if (condition.contains("wind")) {
    return "assets/lottie/windy.json";
  }

  if (condition.contains("clear")) {
    return "assets/lottie/sunny.json";
  }

  if (condition.contains("thunder")) {
    return "assets/lottie/thunder.json";
  }

  return "assets/lottie/sunny.json";
}
