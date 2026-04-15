import 'package:flutter/material.dart';

void main() {
  runApp(const HalteView());
}

class HalteView extends StatelessWidget {
  const HalteView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bus App',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF1976D2),
      ),
      home: const HalteTerdekat(),
    );
  }
}

class HalteTerdekat extends StatefulWidget {
  const HalteTerdekat({super.key});

  @override
  State<HalteTerdekat> createState() => HalteTerdekatState();
}

class HalteTerdekatState extends State<HalteTerdekat> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Center(
        // Biar kontennya di tengah
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 400,
          ), // Maksimal lebar biar kayak HP
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30), // Tikungan luar yang halus
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            // Supaya konten di dalem ikut melengkung
            borderRadius: BorderRadius.circular(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header Biru
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 15,
                  ),
                  color: const Color(0xFF1976D2),
                  child: Row(
                    children: [
                      const Icon(Icons.arrow_back, color: Colors.white),
                      const SizedBox(width: 15),
                      const Text(
                        'Halte Terdekat',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.location_on,
                        color: Colors.orange[400],
                        size: 28,
                      ),
                    ],
                  ),
                ),

                // List Halte (Kolom Konten)
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      _buildHalteTile('Halte A', '500 meter', Colors.green),
                      _buildHalteTile('Halte B', '1 km', Colors.blue),
                      _buildHalteTile('Halte C', '1.5 km', Colors.blueAccent),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // Bottom Navigation Bar Custom
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavItem(Icons.home, 'HOME', true),
                      _buildNavItem(Icons.timeline, 'CARI RUTE', false),
                      _buildNavItem(Icons.crop_square, 'PETA', false),
                      _buildNavItem(Icons.person, 'PROFIL', false),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHalteTile(String title, String distance, Color iconBgColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconBgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.directions_bus,
            color: Colors.white,
            size: 20,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(distance),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? Colors.blue[800] : Colors.grey, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: isActive ? Colors.blue[800] : Colors.grey,
          ),
        ),
      ],
    );
  }
}