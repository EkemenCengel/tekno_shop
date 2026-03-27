import 'cart_item.dart';

/// Order modeli — state snapshot (immutable).
/// Checkout anında sepetin deep copy'sini alır.
class Order {
  final String id;
  final List<CartItem> items;
  final double totalPrice;
  final DateTime dateTime;

  const Order({
    required this.id,
    required this.items,
    required this.totalPrice,
    required this.dateTime,
  });
}
