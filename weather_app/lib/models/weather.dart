class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'] ?? 'Unknown City',

      // FIX 1: Add () after .toDouble and cast as 'num' for safety
      temperature: (json['main']['temp'] as num?)?.toDouble() ?? 0.0,

      description: (json['weather'] != null && json['weather'].isNotEmpty)
          ? json['weather'][0]['main']
          : 'Unknown',

      humidity: json['main']['humidity'] ?? 0,

      // FIX 2: Use ?['speed'] to handle missing 'wind' key in the second test
      windSpeed: (json['wind']?['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }

  String get formattedTemperature => '${temperature.toStringAsFixed(1)}°C';
  String get formattedCity => city.toUpperCase();
  String get formattedDescription => description.toUpperCase();
  String get formattedHumidity => '$humidity%';
  String get formattedWindSpeed => '${windSpeed.toStringAsFixed(1)} m/s';
}