# 🛒 TeknoShop — Flutter E-Ticaret Uygulaması

Flutter **Provider** paketi ile state management kavramlarını kapsayan, tam işlevsel bir e-ticaret mobil uygulamasıdır.

## 📱 Ekran Görüntüleri

| Ürün Kataloğu | Ürün Detay | Sepet & Ödeme |
|:-:|:-:|:-:|
| GridView + Arama + Kategori | Tab + Adet + Favori | Kupon + Checkout |

## 🎯 Öğrenilen State Management Kavramları

| Kavram | Açıklama | Uygulama |
|---|---|---|
| **Local State (setState)** | Widget'a özel, geçici durum | Arama kutusu, kategori filtre, tab seçimi, adet sayacı |
| **Global State (Provider)** | Uygulama genelinde paylaşılan durum | `CartProvider` ile tüm ekranlardan erişilen sepet |
| **Multi-Provider** | Birden fazla bağımsız Provider | Cart + Favorites + Theme + Order: 4 bağımsız Provider |
| **Local vs Global Karar** | Aynı ekranda hangisinin ne zaman kullanılacağı | `ProductDetailScreen`: tab/adet (local) + favori/sepet (global) |
| **State Snapshot (Immutable)** | Mevcut durumun değişmez kopyası | `checkout()` ile sepet verisinin deep copy'sini alma |
| **Side Effect'ler** | `build()` dışında tetiklenen işlemler | SnackBar, AlertDialog, navigasyon |
| **State Debugging** | Durum değişikliklerini izleme | `debugPrint` ile provider metodlarında loglama |

## 🏗️ Proje Yapısı

```
lib/
├── main.dart                        # MultiProvider + BottomNavigationBar
├── models/
│   ├── product.dart                 # Ürün modeli
│   ├── cart_item.dart               # Sepet ürün modeli (copyWith desteği)
│   └── order.dart                   # Sipariş modeli (immutable snapshot)
├── providers/
│   ├── cart_provider.dart           # Sepet + Kupon yönetimi (ChangeNotifier)
│   ├── favorites_provider.dart      # Favori yönetimi (ChangeNotifier)
│   ├── theme_provider.dart          # Tema yönetimi (ChangeNotifier)
│   └── order_provider.dart          # Sipariş geçmişi (ChangeNotifier)
├── data/
│   └── dummy_products.dart          # 12 adet teknoloji ürünü
├── screens/
│   ├── product_list_screen.dart     # Ürün kataloğu (GridView + Arama)
│   ├── product_detail_screen.dart   # Ürün detay (Local + Global State)
│   ├── cart_screen.dart             # Sepet & Ödeme (Kupon + Checkout)
│   ├── favorites_screen.dart        # Favoriler listesi
│   ├── order_history_screen.dart    # Sipariş geçmişi (State Snapshot)
│   └── settings_screen.dart         # Ayarlar (Tema değiştirme)
└── widgets/
    ├── product_card.dart            # Ürün kartı widget'ı
    └── cart_badge.dart              # Sepet ikonu + badge
```

## 🚀 Kurulum ve Çalıştırma

```bash
# Projeyi klonlayın
git clone https://github.com/kullanici/tekno_shop.git
cd tekno_shop

# Bağımlılıkları yükleyin
flutter pub get

# Uygulamayı çalıştırın
flutter run

# APK oluşturun
flutter build apk --debug
```

## 📦 Bağımlılıklar

| Paket | Açıklama |
|---|---|
| [provider](https://pub.dev/packages/provider) | State management |

## ✨ Özellikler

- 🔍 **Ürün Arama & Filtreleme** — Kategoriye göre filtreleme ve metin araması
- 🛒 **Sepet Yönetimi** — Ekleme, silme, adet güncelleme
- 🏷️ **Kupon Sistemi** — `İNDİRİM20` (%20), `TEKNO10` (%10), `YENI50` (%50)
- ❤️ **Favoriler** — Ürünleri favoriye ekleme/çıkarma
- 📋 **Sipariş Geçmişi** — Checkout'taki state snapshot ile kaydedilen siparişler
- 🌗 **Tema Değiştirme** — Açık / Koyu tema desteği
- 🔔 **Side Effect'ler** — SnackBar bildirimleri, AlertDialog onay kutusu

## 🧩 12 Adımlık Lab Rehberi Eşleştirmesi

| Adım | Konu | Dosya(lar) |
|---|---|---|
| 1–6 | Proje kurulumu, CartProvider, GridView, Sepet | `cart_provider.dart`, `product_list_screen.dart`, `cart_screen.dart` |
| 7 | Favori özelliği (local state ile bilerek yanlış → neden global lazım?) | `favorites_provider.dart` |
| 8–9 | FavoritesProvider + ThemeProvider → MultiProvider | `main.dart`, `theme_provider.dart` |
| 10 | Local vs Global aynı ekranda | `product_detail_screen.dart` |
| 11 | State Snapshot (sipariş geçmişi) | `order_provider.dart`, `order_history_screen.dart` |
| 12 | Side Effect'ler + State Debugging | Tüm ekranlar (SnackBar, AlertDialog, debugPrint) |

## 📄 Lisans

Bu proje eğitim amaçlı geliştirilmiştir.
