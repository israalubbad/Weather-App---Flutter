import 'package:flutter/material.dart';
import 'package:weather_app/widgets/hourly_forecast_item.dart';

class HourlyWeather extends StatefulWidget {
  final List<Map<String, dynamic>> forecastList;
  const HourlyWeather({super.key , required this.forecastList});

  @override
  State<HourlyWeather> createState() => _HourlyWeatherState();
}

class _HourlyWeatherState extends State<HourlyWeather> {
  int selectedButton = 0;
  Color bg = Colors.transparent;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(width: 10),
          itemCount: widget.forecastList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final item = widget.forecastList[index];
            final temp = item['temp'];
            final time = item['time'];
            final iconCode = item['icon'];

            return OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor:
                selectedButton == index ? const Color(0xff0FA2FD) : Colors.transparent,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                setState(() => selectedButton = index);
              },
              child: AnimatedScale(
                duration: const Duration(milliseconds: 150),
                scale: selectedButton == index ? 1.1 : 1,
                child: HourlyForecastItem(
                  temp: temp.toString(),
                  iconUrl: 'https://openweathermap.org/img/wn/$iconCode@2x.png',
                  time: time,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
