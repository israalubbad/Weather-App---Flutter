import 'package:flutter/material.dart';

class HourlyForecastItem extends StatelessWidget {
  final String temp;
  final String iconUrl;
  final String time;

  const HourlyForecastItem({
    super.key,
    required this.temp,
    required this.iconUrl,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$temp°', style: const TextStyle(color: Colors.white, fontSize: 12)),
          Expanded(
            child: Image.network(
              iconUrl,
              height: 40,
              width: 40,
            ),
          ),
          Text(time.substring(11, 16),
              style: const TextStyle(color: Colors.white, fontSize: 10)),
        ],
      ),
    );
  }
}
