import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/data_menu.dart';
import '../penyedia/favorite_penyedia.dart';
import '../model/makanan.dart';

// Halaman lain
import 'menu_tampilan.dart';
import 'favorite_tampilan.dart';
import 'login_tampilan.dart';


class BerandaLayar extends ConsumerStatefulWidget {
  const BerandaLayar({super.key});

  @override
  ConsumerState<BerandaLayar> createState() => _BerandaLayarState();
}

class _BerandaLayarState extends ConsumerState<BerandaLayar> {
  final PageController _controller = PageController(viewportFraction: 0.88);
  int halamanAktif = 0;
  int indexNav = 0;

  late Timer timerAuto;

  @override
  void initState() {
    super.initState();

    // Auto carousel
    timerAuto = Timer.periodic(const Duration(seconds: 3), (_) {
      halamanAktif = (halamanAktif + 1) % menuUtama.length;
      _controller.animateToPage(
        halamanAktif,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    timerAuto.cancel();
    _controller.dispose();
    super.dispose();
  }

  // Judul bagian
  Widget judulSection(String teks) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            teks,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const Text(
            "Lihat Semua",
            style: TextStyle(color: Colors.blue),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorit = ref.watch(favoritProvider);

    // Warna Baru
    const Color fixedGreen = Color(0xFF9A0303);

    final halaman = [
      _buildHome(favorit, fixedGreen),
      const MenuTampilan(),
      const FavoriteTampilan(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      appBar: AppBar(
        title: const Text("YOPIFOOD"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginTampilan()),
              );
            },
          ),
        ],
      ),


      body: halaman[indexNav],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: fixedGreen,
        currentIndex: indexNav,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        onTap: (i) => setState(() => indexNav = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Menu"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorit"),
        ],
      ),
    );
  }

  /// HALAMAN BERANDA
  Widget _buildHome(Set favorit, Color themeColor) { // Terima warna tema
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ---------- CAROUSEL ----------
          SizedBox(
            height: 260,
            child: PageView.builder(
              controller: _controller,
              itemCount: menuUtama.length,
              onPageChanged: (i) => setState(() => halamanAktif = i),
              itemBuilder: (context, i) {
                final item = menuUtama[i];
                final isFav = favorit.contains(item.id);

                return Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        image: DecorationImage(
                          image: AssetImage(item.gambar),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // Gradient
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      left: 24,
                      bottom: 32,
                      right: 24,
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.judul,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.deskripsi,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              ref.read(favoritProvider.notifier).toggle(item.id);
                            },
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? themeColor : Colors.white, // <-- BERUBAH
                              size: 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          /// ---------- DOT INDICATOR ----------
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(menuUtama.length, (i) {
              bool aktif = i == halamanAktif;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: aktif ? 16 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: aktif ? themeColor : Colors.grey.shade400, // <-- BERUBAH
                  borderRadius: BorderRadius.circular(6),
                ),
              );
            }),
          ),

          /// ---------- POPULER ----------
          judulSection("Populer"),
          buildHorizontalList(populer, favorit, themeColor), // Kirim warna

          /// ---------- REKOMENDASI ----------
          judulSection("Rekomendasi"),
          buildHorizontalList(rekomendasi, favorit, themeColor), // Kirim warna

          /// ---------- RATING TERATAS ----------
          judulSection("Rating Teratas"),
          buildHorizontalList(topRated, favorit, themeColor), // Kirim warna

          const SizedBox(height: 28),
        ],
      ),
    );
  }

  /// LISTVIEW HORIZONTAL
  Widget buildHorizontalList(List<Makanan> daftar, Set favorit, Color themeColor) { // Terima warna
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16),
        itemCount: daftar.length,
        itemBuilder: (context, i) {
          final item = daftar[i];
          final isFav = favorit.contains(item.id);

          return Container(
            width: 130,
            margin: const EdgeInsets.only(right: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // GAMBAR
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Stack(
                    children: [
                      Image.asset(
                        item.gambar,
                        width: 130,
                        height: 95,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 6,
                        right: 6,
                        child: GestureDetector(
                          onTap: () {
                            ref.read(favoritProvider.notifier).toggle(item.id);
                          },
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? themeColor : Colors.white, // <-- BERUBAH
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),

                // TEKS
                Text(
                  item.judul,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  item.harga,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}