import 'package:flutter/material.dart';
// IMPORT halaman tujuan kamu di sini:
import '../rute/cari_rute.dart';
import '../halte/halte_terdekat.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final String _userName = "Della"; 

  // --- VARIABEL BARU ---
  // Variabel untuk mencatat menu mana yang sedang ditekan (-1 berarti tidak ada)
  int _pressedMenuIndex = -1;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Responsive logic: Lebar max 500px untuk Web agar tetap rapi di tengah
          double maxWidth = constraints.maxWidth > 600 ? 500 : constraints.maxWidth;
          
          return Center(
            child: Container(
              width: maxWidth,
              color: Colors.white,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildHeaderWithStack(),
                          const SizedBox(height: 50),
                          _buildSectionTitle('Menu Utama'),
                          _buildDynamicMenuGrid(), // Menggunakan Grid Dinamis Baru
                          const SizedBox(height: 25),
                          _buildSectionTitle('Rute Terbaru'),
                          _buildRouteList(),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                  _buildBottomNav(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --- HELPER: HEADER & SEARCH BAR (MENGGUNAKAN STACK ANTI-ERROR) ---
  Widget _buildHeaderWithStack() {
    return Stack(
      clipBehavior: Clip.none, // Penting agar search bar tidak terpotong
      children: [
        _buildHeader(),
        Positioned(
          bottom: -25, // Menaruh search bar menumpuk di bawah header
          left: 20,
          right: 20,
          child: _buildSearchBar(),
        ),
      ],
    );
  }

  // --- HELPER: MENU GRID DINAMIS (ANTI-LAYOUT-ERROR) ---
  Widget _buildDynamicMenuGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      // Menggunakan GridView.count dengan shrinkWrap & NeverScrollablePhysics
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
        children: [
          // MENU 0: CARI RUTE
          _buildMenuCard(0, Icons.directions_bus, 'Cari Rute', const Color(0xFFE8F1FB), const Color(0xFF0056B3), Colors.white, Colors.black87,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CariRuteView()))),
          
          // MENU 1: ROUTE MAP
          _buildMenuCard(1, Icons.map_outlined, 'Route Map', const Color(0xFFFFF0E6), const Color(0xFFE67E22), Colors.white, Colors.black87,
            () { /* TODO: Navigasi ke Map */ }),
          
          // MENU 2: HALTE STOPS
          _buildMenuCard(2, Icons.location_on, 'Halte Stops', const Color(0xFFE8F5E9), const Color(0xFF2E7D32), Colors.white, Colors.black87,
            () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HalteTerdekat()))),
          
          // MENU 3: PROFIL
          _buildMenuCard(3, Icons.person, 'Profil', Colors.white24, Colors.white, const Color(0xFF0056B3), Colors.white,
            () { /* TODO: Navigasi ke Profil */ }),
        ],
      ),
    );
  }

  // --- UPDATE FUNGSI _BUILDMENUCARD DENGAN EFEK TEKAN ---
  Widget _buildMenuCard(int index, IconData icon, String label, Color iconBg, Color iconColor, Color cardBg, Color labelColor, VoidCallback onTap) {
    // Cek apakah kartu menu ini sedang ditekan
    final bool isPressed = _pressedMenuIndex == index;

    return GestureDetector(
      // 1. SAAT JARI MENEMPEL: Ubah state jadi ditekan
      onTapDown: (_) => setState(() => _pressedMenuIndex = index),
      
      // 2. SAAT JARI DIANGKAT (KLIK BERHASIL): Jalankan navigasi & reset state
      onTapUp: (_) {
        setState(() => _pressedMenuIndex = -1);
        onTap();
      },
      
      // 3. SAAT JARI DIGESER KELUAR (BATAL KLIK): Reset state
      onTapCancel: () => setState(() => _pressedMenuIndex = -1),

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100), // Efek transisi halus
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(24),
          // --- PERUBAHAN BORDER DI SINI ---
          border: Border.all(
            // Jika ditekan, beri warna abu-abu tebal. Jika tidak, transparan tipis.
            color: isPressed ? Colors.grey.shade400 : Colors.black.withOpacity(0.04),
            width: isPressed ? 3.0 : 1.0, 
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(18)),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(height: 12),
            Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: labelColor, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  // --- SISA WIDGET HELPER (HEADER, SEARCHBAR, LIST RUTE, NAV TETAP SAMA) ---
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 25, right: 25, bottom: 50),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF0056B3), Color(0xFF1976D2), Color(0xFF1E88E5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [const Icon(Icons.directions_bus, color: Colors.white, size: 22), const SizedBox(width: 8), const Text('Bus Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))]),
            const SizedBox(height: 25),
            Text('Hi, $_userName 👋', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
            const Text('Mau kemana hari ini?', style: TextStyle(color: Colors.white70, fontSize: 14)),
          ]),
          const Icon(Icons.menu, color: Colors.white, size: 30),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 5))]),
      child: Row(children: [const Icon(Icons.search, color: Colors.grey, size: 20), const SizedBox(width: 10), Expanded(child: TextField(controller: _searchController, decoration: const InputDecoration(hintText: 'Cari halte atau rute...', border: InputBorder.none, isDense: true, hintStyle: TextStyle(fontSize: 14, color: Colors.grey)))), const Icon(Icons.tune, color: Color(0xFF0056B3), size: 20)]),
    );
  }

  Widget _buildSectionTitle(String title) => Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5), child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)));

  Widget _buildRouteList() => Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Column(children: [_buildRouteItem('Bus A — Terminal ➜ Mall', 'A ➜ B ➜ C', Colors.green), const SizedBox(height: 12), _buildRouteItem('Bus B — Stasiun ➜ Kampus', 'D ➜ E ➜ F', Colors.blue)]));

  Widget _buildRouteItem(String name, String rute, Color badgeColor) => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.black.withOpacity(0.05))), child: Row(children: [Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), shape: BoxShape.circle), child: const Icon(Icons.directions_bus, color: Colors.blue, size: 20)), const SizedBox(width: 15), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)), Text(rute, style: const TextStyle(fontSize: 12, color: Colors.grey))])), Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: badgeColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Text('Aktif', style: TextStyle(color: badgeColor, fontSize: 11, fontWeight: FontWeight.bold)))]));

  Widget _buildBottomNav() => BottomNavigationBar(
    currentIndex: _selectedIndex,
    onTap: (i) => setState(() => _selectedIndex = i),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: const Color(0xFF0056B3),
    items: const [BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'HOME'), BottomNavigationBarItem(icon: Icon(Icons.alt_route_rounded), label: 'CARI RUTE'), BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'PETA'), BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'PROFIL')],
  );
}