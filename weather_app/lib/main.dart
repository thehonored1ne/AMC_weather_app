import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/weather_screen.dart';

Future<void> main() async {
  // Load the .env file
  await dotenv.load(fileName: ".env");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 1. Add this line to change the background color globally
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE1BEE7),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const WeatherScreen(),
    );
  }
}