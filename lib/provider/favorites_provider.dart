import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier() : super({});

  void toggleFavorite(String productId) {
    final newState = Set<String>.from(state); //copia del estado actual

  if (newState.contains(productId)) { //si es que esta con like se quita sino no
    newState.remove(productId);
  } else {
    newState.add(productId);
  }

  state = newState;
}

  bool isFavorite(String productId) => state.contains(productId);

  void clear(){
    state = {}; //borra los corazones
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  return FavoritesNotifier();
});
