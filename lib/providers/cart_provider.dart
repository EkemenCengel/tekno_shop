import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

/// Sepet yönetimi — Global State (Provider)
class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};

  // Kupon sistemi
  String? _appliedCoupon;
  double _discountPercent = 0;

  // Tanımlı kupon kodları
  static const Map<String, double> _validCoupons = {
    'İNDİRİM20': 20,
    'INDIRIM20': 20,
    'TEKNO10': 10,
    'YENI50': 50,
  };

  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  String? get appliedCoupon => _appliedCoupon;
  double get discountPercent => _discountPercent;

  int get totalItemQuantity {
    int total = 0;
    _items.forEach((key, item) => total += item.quantity);
    return total;
  }

  /// Ara Toplam (kupon öncesi)
  double get subtotal {
    double total = 0.0;
    _items.forEach((key, item) => total += item.totalPrice);
    return total;
  }

  /// İndirim tutarı
  double get discountAmount => subtotal * (_discountPercent / 100);

  /// Toplam (kupon sonrası)
  double get totalPrice => subtotal - discountAmount;

  /// Kupon uygula
  bool applyCoupon(String code) {
    final upperCode = code.toUpperCase().trim();
    if (_validCoupons.containsKey(upperCode)) {
      _appliedCoupon = upperCode;
      _discountPercent = _validCoupons[upperCode]!;
      debugPrint('[CartProvider] Kupon uygulandı: $upperCode (%$_discountPercent indirim)');
      notifyListeners();
      return true;
    }
    debugPrint('[CartProvider] Geçersiz kupon kodu: $code');
    return false;
  }

  /// Kuponu kaldır
  void removeCoupon() {
    debugPrint('[CartProvider] Kupon kaldırıldı: $_appliedCoupon');
    _appliedCoupon = null;
    _discountPercent = 0;
    notifyListeners();
  }

  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += 1;
      debugPrint('[CartProvider] Ürün miktarı artırıldı: ${product.name} -> ${_items[product.id]!.quantity}');
    } else {
      _items[product.id] = CartItem(product: product);
      debugPrint('[CartProvider] Yeni ürün eklendi: ${product.name}');
    }
    notifyListeners();
  }

  void addToCartWithQuantity(Product product, int quantity) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += quantity;
      debugPrint('[CartProvider] Ürün miktarı artırıldı: ${product.name} -> ${_items[product.id]!.quantity}');
    } else {
      _items[product.id] = CartItem(product: product, quantity: quantity);
      debugPrint('[CartProvider] Yeni ürün eklendi: ${product.name} x$quantity');
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    debugPrint('[CartProvider] Ürün silindi: ${_items[productId]?.product.name}');
    _items.remove(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    if (_items.containsKey(productId)) {
      if (quantity <= 0) {
        removeFromCart(productId);
      } else {
        _items[productId]!.quantity = quantity;
        debugPrint('[CartProvider] Miktar güncellendi: ${_items[productId]!.product.name} -> $quantity');
        notifyListeners();
      }
    }
  }

  /// State Snapshot — checkout anında sepetin deep copy'sini döndürür
  List<CartItem> checkout() {
    debugPrint('[CartProvider] Checkout yapılıyor. Toplam: $totalPrice TL');
    // Deep copy — state snapshot (immutable)
    final snapshot = _items.values
        .map((item) => item.copyWith())
        .toList();
    _items.clear();
    _appliedCoupon = null;
    _discountPercent = 0;
    notifyListeners();
    debugPrint('[CartProvider] Sepet temizlendi.');
    return snapshot;
  }

  void clearCart() {
    debugPrint('[CartProvider] Sepet temizleniyor...');
    _items.clear();
    _appliedCoupon = null;
    _discountPercent = 0;
    notifyListeners();
  }
}
