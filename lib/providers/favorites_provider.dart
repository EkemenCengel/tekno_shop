import 'package:flutter/foundation.dart';
import '../models/product.dart';

/// Favori yönetimi — Global State (Provider)
class FavoritesProvider with ChangeNotifier {
  final List<Product> _favorites = [];

  List<Product> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(String productId) {
    return _favorites.any((p) => p.id == productId);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product.id)) {
      _favorites.removeWhere((p) => p.id == product.id);
      debugPrint('[FavoritesProvider] Favoriden çıkarıldı: ${product.name}');
    } else {
      _favorites.add(product);
      debugPrint('[FavoritesProvider] Favoriye eklendi: ${product.name}');
    }
    notifyListeners();
  }
}
