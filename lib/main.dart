import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'events_screen.dart';
import 'details_screen.dart';

void main() {
  runApp(const SpotlyApp());
}

class SpotlyApp extends StatelessWidget {
  const SpotlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spotly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
      ),
      // we'll register routes so tapping Events works
      routes: {
        '/': (context) => const HomeScreen(),
        '/events': (context) => const EventsScreen(),
        '/details': (context) => const DetailsScreen(),
      },
      initialRoute: '/',
    );
  }
}
