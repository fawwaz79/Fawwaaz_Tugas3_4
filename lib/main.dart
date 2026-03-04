import 'package:flutter/material.dart';

import 'pages/homepage.dart';
import 'pages/inforute.dart';
import 'pages/schedule.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Info Bus',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF64748B), // warna kalem
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomePage(),
        '/route': (_) => const RouteInfoPage(),
        '/schedule': (_) => const ScheduleCheckPage(),
      },
    );
  }
}
