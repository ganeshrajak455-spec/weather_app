import 'package:flutter/material.dart';
import 'package:wheather_app/wheather_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final WeatherService weatherService = WeatherService();

  Map<String, dynamic>? weatherData;

  final TextEditingController cityController =
      TextEditingController();

  bool isLoading = false;

  void getWeather() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data =
          await weatherService.fetchWeather(cityController.text);

      setState(() {
        weatherData = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  String getWeatherIcon(String condition) {
     if (condition.contains("cloud")) {
      return "☁️";
    } else if (condition.contains("rain")) {
      return "🌧️";
    } else if (condition.contains("clear")) {
      return "☀️";
    } else if (condition.contains("snow")) {
      return "❄️";
    } else {
      return "🌤️";
    }
  }

  @override
  Widget build(BuildContext context) {

    final condition =
        weatherData?['weather'][0]['main']
                ?.toString()
                .toLowerCase() ??
            "";

    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff4facfe),
              Color(0xff00f2fe),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                const SizedBox(height: 20),

                const Text(
                  "Weather App",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                TextField(
                  controller: cityController,

                  style: const TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "Enter city name",
                    hintStyle:
                        const TextStyle(color: Colors.white70),

                    filled: true,
                    fillColor: Colors.white24,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),

                    prefixIcon: const Icon(
                      Icons.location_city,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: getWeather,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                    ),

                    child: isLoading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Get Weather",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 30),

                if (weatherData != null)
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [

                          Text(
                            getWeatherIcon(condition),
                            style: const TextStyle(
                              fontSize: 100,
                            ),
                          ),

                          Text(
                            weatherData!['name'],
                            style: const TextStyle(
                              fontSize: 35,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "${weatherData!['main']['temp']} °C",
                            style: const TextStyle(
                              fontSize: 55,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            weatherData!['weather'][0]
                                    ['description']
                                .toString()
                                .toUpperCase(),
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.white70,
                            ),
                          ),

                          const SizedBox(height: 30),

                          Container(
                            padding: const EdgeInsets.all(20),

                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius:
                                  BorderRadius.circular(25),
                            ),

                            child: Column(
                              children: [

                                weatherTile(
                                  "Feels Like",
                                  "${weatherData!['main']['feels_like']} °C",
                                  Icons.thermostat,
                                ),

                                weatherTile(
                                  "Humidity",
                                  "${weatherData!['main']['humidity']} %",
                                  Icons.water_drop,
                                ),

                                weatherTile(
                                  "Wind Speed",
                                  "${weatherData!['wind']['speed']} m/s",
                                  Icons.air,
                                ),

                                weatherTile(
                                  "Pressure",
                                  "${weatherData!['main']['pressure']} hPa",
                                  Icons.speed,
                                ),

                                weatherTile(
                                  "Visibility",
                                  "${weatherData!['visibility']} m",
                                  Icons.remove_red_eye,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget weatherTile(
    String title,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),

      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.white,
            size: 30,
          ),

          const SizedBox(width: 15),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),

          const Spacer(),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}