import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Notifier untuk menyimpan ID makanan yang difavoritkan.
class FavoritNotifier extends StateNotifier<Set<String>> {
  FavoritNotifier() : super({});

  /// Menambah atau menghapus favorit
  void toggle(String id) {
    final updateSet = {...state};
    if (updateSet.contains(id)) {
      updateSet.remove(id);
    } else {
      updateSet.add(id);
    }
    state = updateSet;
  }

  /// Mengecek apakah makanan favorit
  bool isFavorit(String id) => state.contains(id);
}

/// Provider global untuk favorit
final favoritProvider =
StateNotifierProvider<FavoritNotifier, Set<String>>((ref) {
  return FavoritNotifier();
});
