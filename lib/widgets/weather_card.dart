import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/widgets/country_picker.dart';
import 'package:weather_app/widgets/weather_stat.dart';

class WeatherCard extends StatefulWidget {
  final Weather weather_data;
  const WeatherCard({super.key, required this.weather_data});

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  late String city;
  late String country;
  late String temp;
  late String wind;
  late String humidity;
  late String clouds;
  late int condition;
  late String iconUrl;

  TextEditingController countryT = TextEditingController();
  TextEditingController state = TextEditingController();
  TextEditingController cityT = TextEditingController();

  void updateUi() {
    setState(() {
      city = widget.weather_data.city;
      country = widget.weather_data.country;
      temp = widget.weather_data.temp;
      wind = widget.weather_data.wind;
      humidity = widget.weather_data.humidity;
      clouds = widget.weather_data.clouds;
      condition = widget.weather_data.condition;
      iconUrl = widget.weather_data.iconUrl;
    });
  }

  @override
  void initState() {
    super.initState();
    updateUi();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(50)),
          border: Border.all(color: const Color(0xB0FFFFFF), width: 0.4),
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xff15BDF6), Color(0xFF065FAC)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF065FAC).withOpacity(0.5),
              spreadRadius: -12.0,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CountryPicker(),
                      ),
                    );

                    if (result != null &&
                        result['country'] != null &&
                        result['city'] != null &&
                        result['country'].toString().isNotEmpty &&
                        result['city'].toString().isNotEmpty) {
                      Weather newWeather = Weather();
                      await newWeather.getWeatherByLocation(
                        country: result['country'],
                        state: result['state'] ?? '',
                        city: result['city'],
                      );
                        // update weather by country , city and state
                      setState(() {
                        widget.weather_data.city = newWeather.city;
                        widget.weather_data.country = newWeather.country;
                        widget.weather_data.temp = newWeather.temp;
                        widget.weather_data.wind = newWeather.wind;
                        widget.weather_data.humidity = newWeather.humidity;
                        widget.weather_data.clouds = newWeather.clouds;
                        widget.weather_data.condition = newWeather.condition;
                        widget.weather_data.icon = newWeather.icon;
                      });

                      updateUi();
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(30, 30),
                    shape: const CircleBorder(),
                    side: const BorderSide(color: Color(0xCCFFFFFF)),
                  ),
                  child: const Icon(
                    Icons.more_horiz_sharp,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.location_pin,
                        color: Colors.white, size: 24),
                    const SizedBox(width: 4),
                    Text(
                      country,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                const Icon(Icons.more_vert_outlined, color: Colors.white),
              ],
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 1, color: Colors.white),
              ),
              child: Text(
                city,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),

            Expanded(
              child: Image.network(
                iconUrl,
                height: 120,
                width: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Image.asset('assets/images/cloud.png'),
              ),
            ),

            Text(
              '$temp°',
              style: const TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              '$country, $city',
              style: const TextStyle(color: Colors.white),
            ),

            Text(
              DateFormat('EEEE, d MMMM').format(DateTime.now()),
              style: const TextStyle(color: Colors.white54, fontSize: 10),
            ),

            const Divider(color: Colors.white12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                WeatherStat(
                  icon: Icons.wind_power_outlined,
                  value: '$wind km/h',
                  label: 'Wind',
                ),
                WeatherStat(
                  icon: Icons.water_drop_outlined,
                  value: '$humidity%',
                  label: 'Humidity',
                ),
                WeatherStat(
                  icon: Icons.waves,
                  value: '$clouds%',
                  label: 'Chance\nof rain',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
