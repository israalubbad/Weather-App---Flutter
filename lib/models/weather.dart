import 'package:weather_app/models/user_Location.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:weather_app/utils/networking.dart';

class Weather {
  late String city;
  late String country;
  late String temp;
  late String wind;
  late String humidity;
  late String clouds;
  late int condition;
  late String icon;

  Future<void> getWeather() async {
    UserLocation userLocation = UserLocation();
    await userLocation.getLocation();

    Map<String, dynamic> weatherInfo = await NetworkHelper(
      "https://api.openweathermap.org/data/2.5/weather?lat=${userLocation.latitude}&lon=${userLocation.longitude}&appid=$API_KEY&units=metric",
    ).getData();

    country = weatherInfo['sys']['country'].toString();
    city = weatherInfo['name'].toString();
    temp = (weatherInfo['main']['temp'] as num).toStringAsFixed(1);
    wind = weatherInfo['wind']['speed'].toString();
    clouds = weatherInfo['clouds']['all'].toString();
    humidity = weatherInfo['main']['humidity'].toString();
    condition = weatherInfo['weather'][0]['id'];
    icon = weatherInfo['weather'][0]['icon'];
  }

  Future<List<Map<String, dynamic>>> getForecast() async {
    UserLocation userLocation = UserLocation();
    await userLocation.getLocation();

    Map<String, dynamic> forecastData = await NetworkHelper(
      "https://api.openweathermap.org/data/2.5/forecast?lat=${userLocation.latitude}&lon=${userLocation.longitude}&appid=$API_KEY&units=metric",
    ).getData();

    List<dynamic> list = forecastData['list'];
    return list.take(8).map((item) {
      return {
        'time': item['dt_txt'],
        'temp': (item['main']['temp'] as num).toDouble(),
        'icon': item['weather'][0]['icon'],
      };
    }).toList();
  }
  Future<void> getWeatherByLocation({
    required String country,
    required String state,
    required String city,
  }) async {
    final query = "$city,$state,$country";
    final weatherInfo = await NetworkHelper(
      "https://api.openweathermap.org/data/2.5/weather?q=$query&appid=$API_KEY&units=metric",
    ).getData();

    this.country = weatherInfo['sys']['country'].toString();
    this.city = weatherInfo['name'].toString();
    this.temp = (weatherInfo['main']['temp'] as num).toStringAsFixed(1);
    this.wind = weatherInfo['wind']['speed'].toString();
    this.clouds = weatherInfo['clouds']['all'].toString();
    this.humidity = weatherInfo['main']['humidity'].toString();
    this.condition = weatherInfo['weather'][0]['id'];
    this.icon = weatherInfo['weather'][0]['icon'];
  }


  String get iconUrl => 'https://openweathermap.org/img/wn/$icon@2x.png';
}
