import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:weather_application/model/weather_model.dart';

class WeatherService {
  static const String _baseUrl = 'http://api.weatherapi.com/v1';

  String get _apiKey => dotenv.env['WEATHER_API_KEY'] ?? '';

  // текущая погода
  Future<WeatherModel> getCurrentWeather(String location) async {
    final uri = Uri.parse(
      '$_baseUrl/current.json?key=$_apiKey&q=$location&lang=ru'
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      return WeatherModel.fromJson(data);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['error']['message']);
    }
  }

  //прогноз на несколько дней
  Future<Map<String, dynamic>> getForecast(String location, int days) async {
    final uri = Uri.parse(
      '$_baseUrl/forecast.json?key=$_apiKey&q=$location&days=$days&lang=ru'
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } else {
      throw Exception('Ошибка получения прогноза: ${response.statusCode}');
    }
  }

  //поиск города(интерфейс к нему еще не готов)
  Future<List<String>> searchCity(String query) async {
    final uri = Uri.parse(
      '$_baseUrl/search.json?key=$_apiKey&q=$query',
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => '${item['name']}, ${item['country']}').toList();
    } else {
      return [];
    }
  }

  //погода по айпи(автоопределение локации)
  Future<WeatherModel> getWeatherByIp() async {
    return getCurrentWeather('auto:ip');
  }
}