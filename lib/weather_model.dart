class WeatherModel {
  final String city;
  final double temp;
  final String decription;
  final String icon;
  final double maxtemp;
  final int humidity;
  final double mintemp;

  WeatherModel({
    required this.city,
    required this.temp,
    required this.decription,
    required this.icon,
    required this.maxtemp,
    required this.humidity,
    required this.mintemp,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['name'],
      temp: json['main']['temp'],
      decription: json['weather'][0]['description'],
      icon: json['weather'][0]['icon'],
      humidity: json['main']['humidity'],
      maxtemp: (json['main']['temp_max'] as num).toDouble(),
      mintemp: (json['main']['temp_min'] as num).toDouble(),
    );
  }
}
