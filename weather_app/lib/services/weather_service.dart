import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherService {
  // REMOVED: static const apiKey = ... (This causes the error)
  static const baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String city) async {
    try {
      // FIX 1: Access the key inside the method
      final apiKey = dotenv.env['API_KEY'];

      // Optional: Safety check
      if (apiKey == null || apiKey.isEmpty) {
        throw Exception('API Key is missing! Check your .env file.');
      }

      String url = '$baseUrl?q=$city&appid=$apiKey&units=metric';

      // WEB FIX: Handle CORS using a proxy
      if (kIsWeb) {
        // corsproxy.io expects the target URL to be appended directly
        url = 'https://corsproxy.io/?' + Uri.encodeComponent(url);
      }

      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 400) {
        throw Exception('Invalid request: Please check the city name.');
      } else if (response.statusCode == 404) {
        throw Exception('City "$city" not found.');
      } else {
        throw Exception('Failed to fetch weather (Status: ${response.statusCode})');
      }
    } catch (e) {
      // Clean up the error message for the UI
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }
}