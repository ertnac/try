import 'package:flutter/material.dart';
import 'landing/landing_page.dart';
import 'home/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Plant Guardian',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey[50],
        fontFamily: 'Inter',
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green[700],
          elevation: 0,
        ),
      ),
      home: LandingPage(), // Start with LandingPage instead of HomePage
      routes: {
        '/home': (context) => HomePage(), // Route to home after login
      },
    );
  }
}