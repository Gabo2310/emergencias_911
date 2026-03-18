// App Emergencias 911 - TU_NOMBRE - Matrícula: TU_MATRICULA
// Desarrollada con Flutter y Dart

import 'package:flutter/material.dart';
import 'screens/event_list_screen.dart';

void main() {
  runApp(const Emergencias911App());
}

class Emergencias911App extends StatelessWidget {
  const Emergencias911App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Emergencias 911',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFCC0000), // Rojo emergencia
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const EventListScreen(),
    );
  }
}