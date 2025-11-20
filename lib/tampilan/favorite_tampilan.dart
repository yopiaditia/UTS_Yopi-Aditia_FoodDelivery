import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/favorit_provider.dart';
import '../data/data_menu.dart';
import '../model/makanan.dart';


class FavoriteTampilan extends ConsumerWidget {
  const FavoriteTampilan({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritIds = ref.watch(favoritProvider);

    /// Gabungkan semua menu
    final List<Makanan> semua = [
      ...menuUtama,
      ...populer,
      ...rekomendasi,
      ...topRated,
    ];

    /// Ambil hanya makanan yang ID-nya ada di favoritProvider
    final List<Makanan> favoritList =
    semua.where((item) => favoritIds.contains(item.id)).toList();

    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("Favorit Saya"),
      //   centerTitle: true,
      // ),

      body: favoritList.isEmpty
          ? const Center(
        child: Text(
          "Belum ada makanan favorit",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black54,
          ),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favoritList.length,
        itemBuilder: (context, index) {
          final item = favoritList[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  item.gambar,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                item.judul,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                item.harga,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                ),
              ),

              /// CLICK DELETE FAVORIT
              trailing: IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () {
                  var toggle = ref.read(favoritProvider.notifier).toggle(item.id as Makanan);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

extension on StateController<List<Map<String, dynamic>>> {
  toggle(String id) {}
}
