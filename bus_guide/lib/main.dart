import 'package:flutter/material.dart';
import 'features/home/home_view.dart';
import 'package:bus_guide/features/rute/cari_rute.dart';
import 'package:bus_guide/features/halte/halte_terdekat.dart';

void main() {
  runApp(const BusGuideApp());
}

class BusGuideApp extends StatelessWidget {
  const BusGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bus Guide',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0056B3)),
        useMaterial3: true,
        fontFamily: 'Sans-Serif',
      ),
      // Langsung arahkan ke halaman Home
      home: const HomeView(),
    );
  }
}