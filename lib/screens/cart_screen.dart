import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';

/// Sepet & Ödeme Ekranı — kupon, adet güncelleme, checkout
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _couponController = TextEditingController();

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Consumer<CartProvider>(
          builder: (_, cart, __) => Text('Sepetim (${cart.totalItemQuantity})'),
        ),
        actions: [
          // Temizle butonu
          Consumer<CartProvider>(
            builder: (_, cart, __) {
              if (cart.itemCount == 0) return const SizedBox.shrink();
              return TextButton(
                onPressed: () {
                  cart.clearCart();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Sepet temizlendi'),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                },
                child: const Text(
                  'Temizle',
                  style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<CartProvider>(
        builder: (ctx, cart, child) {
          if (cart.itemCount == 0) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text('Sepetiniz boş',
                      style: TextStyle(fontSize: 18, color: Colors.grey[600])),
                  const SizedBox(height: 8),
                  Text('Hadi alışverişe başla!',
                      style: TextStyle(fontSize: 14, color: Colors.grey[500])),
                ],
              ),
            );
          }

          final items = cart.items.values.toList();

          return Column(
            children: [
              // Ürün listesi
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: items.length,
                  itemBuilder: (ctx, index) {
                    final item = items[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            // Ürün görseli
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                item.product.imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 60,
                                  height: 60,
                                  color: theme.colorScheme.surfaceContainerHighest,
                                  child: const Icon(Icons.image, size: 24),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Ürün bilgileri
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.product.name,
                                    style: theme.textTheme.titleSmall
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '₺${item.product.price.toStringAsFixed(0)}',
                                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            // Adet kontrolleri [-] adet [+]
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: () => cart.updateQuantity(
                                        item.product.id, item.quantity - 1),
                                    child: const Padding(
                                      padding: EdgeInsets.all(6),
                                      child: Text(' - ', style: TextStyle(
                                          fontWeight: FontWeight.bold, fontSize: 16)),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    child: Text(
                                      '${item.quantity}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold, fontSize: 15),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () => cart.updateQuantity(
                                        item.product.id, item.quantity + 1),
                                    child: const Padding(
                                      padding: EdgeInsets.all(6),
                                      child: Text(' + ', style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: Color(0xFF00BFA5))),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Silme butonu
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                              iconSize: 22,
                              onPressed: () {
                                cart.removeFromCart(item.product.id);
                                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${item.product.name} sepetten çıkarıldı'),
                                    backgroundColor: Colors.redAccent,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Alt kısım — Kupon + Fiyat + Satın Al
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color ?? theme.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Kupon kodu alanı
                      Row(
                        children: [
                          const Icon(Icons.local_offer, color: Color(0xFFFF9800), size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: cart.appliedCoupon != null
                                ? Row(
                                    children: [
                                      Text(
                                        'Kupon: ${cart.appliedCoupon}',
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF00BFA5),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Text('Uygulandı ✅',
                                            style: TextStyle(
                                                color: Colors.white, fontSize: 12)),
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        icon: const Icon(Icons.close, size: 18),
                                        onPressed: () => cart.removeCoupon(),
                                      ),
                                    ],
                                  )
                                : Row(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          controller: _couponController,
                                          decoration: InputDecoration(
                                            hintText: 'Kupon kodu girin',
                                            hintStyle: const TextStyle(fontSize: 13),
                                            isDense: true,
                                            contentPadding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 8),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300),
                                            ),
                                          ),
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      ElevatedButton(
                                        onPressed: () {
                                          final code = _couponController.text;
                                          if (code.isEmpty) return;
                                          final success = cart.applyCoupon(code);
                                          if (success) {
                                            _couponController.clear();
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text('Kupon uygulandı! 🎉'),
                                                backgroundColor: Color(0xFF00BFA5),
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text('Geçersiz kupon kodu'),
                                                backgroundColor: Colors.redAccent,
                                              ),
                                            );
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFF00BFA5),
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                        child: const Text('Uygula'),
                                      ),
                                    ],
                                  ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(height: 1),
                      const SizedBox(height: 12),

                      // Ara Toplam
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Ara Toplam:',
                              style: TextStyle(fontSize: 14)),
                          Text(
                            '₺${cart.subtotal.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 14,
                              color: cart.appliedCoupon != null
                                  ? Colors.orange
                                  : null,
                              decoration: cart.appliedCoupon != null
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ],
                      ),

                      // İndirim (varsa)
                      if (cart.appliedCoupon != null) ...[
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'İndirim (%${cart.discountPercent.toStringAsFixed(0)}):',
                              style: const TextStyle(
                                  fontSize: 14, color: Color(0xFF00BFA5)),
                            ),
                            Text(
                              '-₺${cart.discountAmount.toStringAsFixed(0)}',
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF00BFA5),
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],

                      const SizedBox(height: 4),
                      // Toplam
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Toplam:',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '₺${cart.totalPrice.toStringAsFixed(0)}',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF00BFA5),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Satın Al butonu
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Side Effect — AlertDialog
                            showDialog(
                              context: context,
                              builder: (dCtx) => AlertDialog(
                                title: const Text('Siparişi Onayla'),
                                content: Text(
                                  'Toplam ₺${cart.totalPrice.toStringAsFixed(2)} tutarında '
                                  '${cart.totalItemQuantity} ürün sipariş verilecek.'
                                  '${cart.appliedCoupon != null ? '\n\nKupon: ${cart.appliedCoupon} (%${cart.discountPercent.toStringAsFixed(0)} indirim)' : ''}'
                                  '\n\nOnaylıyor musunuz?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(dCtx).pop(),
                                    child: const Text('İptal'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(dCtx).pop();
                                      // State Snapshot — checkout
                                      final totalPrice = cart.totalPrice;
                                      final snapshot = cart.checkout();
                                      Provider.of<OrderProvider>(context,
                                              listen: false)
                                          .addOrder(snapshot, totalPrice);
                                      // Side Effect — SnackBar
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content:
                                              Text('Siparişiniz başarıyla oluşturuldu! 🎉'),
                                          backgroundColor: Color(0xFF00BFA5),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                      Navigator.of(context).pop();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF00BFA5),
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text('Onayla'),
                                  ),
                                ],
                              ),
                            );
                          },
                          icon: const Icon(Icons.shopping_bag),
                          label: Text(
                            'Satın Al (${cart.totalItemQuantity} Ürün)',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00BFA5),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
