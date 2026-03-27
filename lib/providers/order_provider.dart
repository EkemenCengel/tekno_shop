import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

/// Sipariş geçmişi yönetimi — Global State (Provider)
class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  /// Checkout snapshot'ından yeni sipariş oluşturur
  void addOrder(List<CartItem> cartSnapshot, double totalPrice) {
    final order = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      items: cartSnapshot,
      totalPrice: totalPrice,
      dateTime: DateTime.now(),
    );
    _orders.insert(0, order);
    debugPrint('[OrderProvider] Yeni sipariş eklendi: ${order.id} — ${order.items.length} ürün, ${order.totalPrice} TL');
    notifyListeners();
  }
}
