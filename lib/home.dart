import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:weather/animation.dart';
import 'package:weather/weather_provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final TextEditingController citycontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Consumer<WeatherProvider>(
            builder: (context, weatherprovider, child) {
              return AnimatedContainer(
                duration: const Duration(seconds: 2),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: weatherprovider.gradientColors,
                  ),
                ),
              );
            },
          ),
          SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    SafeArea(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: TextField(
                          style: TextStyle(color: Colors.white),
                          onSubmitted: (value) {
                            context.read<WeatherProvider>().getweather(value);
                            FocusScope.of(context).unfocus();
                          },
                          controller: citycontroller,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(vertical: 20),
                            border: InputBorder.none,
                            hint: Text(
                              'Enter City',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            suffixIcon: SizedBox(
                              width: 48,
                              child: Align(
                                alignment: Alignment.center,
                                child: IconButton(
                                  onPressed: () {
                                    context.read<WeatherProvider>().getweather(citycontroller.text);
                                    FocusScope.of(context).unfocus();
                                  },
                                  icon: Icon(Icons.search, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),
                    Consumer<WeatherProvider>(
                      builder: (context, provider, child) {
                        if (provider.isLoading) {
                          return const CircularProgressIndicator(color: Colors.white);
                        }

                        if (provider.error != null) {
                          return Column(
                            children: [
                              Lottie.asset("assets/error.json", height: 200),
                              const SizedBox(height: 10),
                              Text(
                                provider.error!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          );
                        }

                        if (provider.weather != null) {
                          return Column(
                            children: [
                              Text(
                                provider.weather!.city,
                                style: TextStyle(
                                  fontSize: 50,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Lottie.asset(
                                getWeatherAnimation(provider.weather!.decription),
                                height: 200,
                              ),
                              Text(
                                '${provider.weather!.temp}°C',
                                style: TextStyle(
                                  fontSize: 40,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                provider.weather!.decription[0].toUpperCase() +
                                    provider.weather!.decription.substring(1),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 35,
                                ),
                              ),
                              SizedBox(height: 40),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                height: 150,
                                child: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: 60,

                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Lottie.asset('assets/lottie/max_temp.json', height: 50),
                                          Text(
                                            'Max Temp',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            provider.weather!.maxtemp.toString(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Lottie.asset('assets/lottie/wind.json', height: 50),
                                          Text(
                                            'Humidity',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            provider.weather!.humidity.toString(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Lottie.asset('assets/lottie/min_temp.json', height: 50),
                                          Text(
                                            'Min Temp',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            provider.weather!.mintemp.toString(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else {
                          return SizedBox(
                            height: 200,
                            width: 200,
                            child: Lottie.asset('assets/lottie/locate.json'),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
