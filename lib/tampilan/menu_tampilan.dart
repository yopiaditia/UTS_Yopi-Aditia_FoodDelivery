import 'package:flutter/material.dart';
import '../data/data_menu.dart';
import '../model/makanan.dart';

class MenuTampilan extends StatelessWidget {
  const MenuTampilan({super.key});

  @override
  Widget build(BuildContext context) {
    const Color themeColor = Color(0xFFB22222);

    // Gabungkan seluruh menu
    final List<Makanan> semuaMenu = [
      ...menuUtama,
      ...populer,
      ...rekomendasi,
      ...topRated,
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // appBar: AppBar(
      //   title: const Text("Semua Menu"),
      //   centerTitle: true,
      // ),

      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: semuaMenu.length,
        itemBuilder: (context, index) {
          final item = semuaMenu[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// GAMBAR MENU
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    item.gambar,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// JUDUL MENU + FAVORIT
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.judul,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                              ),
                            ),
                          ),

                          Icon(Icons.favorite_border, color: themeColor, size: 24),
                        ],
                      ),

                      const SizedBox(height: 6),

                      /// HARGA
                      Text(
                        item.harga,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// BUTTON PESAN (opsional)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Pesan Sekarang",
                            style: TextStyle(fontSize: 15, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
