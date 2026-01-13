import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart'; // Ensure this path matches your project structure

void main() {
  group('Weather Model Test', () {
    test('should return a valid Weather model from OpenWeatherMap JSON', () {
      // 1. Arrange: Create a realistic sample response for Manila
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.05,
          "feels_like": 35.05,
          "temp_min": 30.01,
          "temp_max": 32.22,
          "pressure": 1008,
          "humidity": 62
        },
        "visibility": 10000,
        "wind": {"speed": 4.12, "deg": 100},
        "clouds": {"all": 75},
        "dt": 1698754800,
        "sys": {
          "type": 1,
          "id": 7905,
          "country": "PH",
          "sunrise": 1698712345,
          "sunset": 1698753890
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final result = Weather.fromJson(jsonMap);

      // 3. Assert: Check if the fields are parsed correctly
      // Note: Update these property names to match your actual Weather model fields
      expect(result.city, "Manila");
      expect(result.temperature, 31.05);
      expect(result.description, "Clouds");

      // Additional optional checks depending on your model fields:
      // expect(result.humidity, 62);
      // expect(result.description, "broken clouds");
    });

    test('should handle temperature as an integer or double (JSON flexibility)', () {
      final Map<String, dynamic> jsonMap = {
        "weather": [{"main": "Clear"}],
        "main": {"temp": 30}, // Integer version of temperature
        "name": "Manila"
      };

      final result = Weather.fromJson(jsonMap);

      expect(result.temperature, 30.0);
    });
  });
}