# 🛍️ Patta Shop - Modern Minimalist E-Commerce App

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-3.0+-blue?logo=flutter" alt="Flutter">
  <img src="https://img.shields.io/badge/License-MIT-green" alt="License">
  <img src="https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey" alt="Platform">
</div>

Modern ve minimalist tasarıma sahip, Patta mağazasından ilham alınarak geliştirilmiş Flutter e-ticaret uygulaması.

## ✨ Özellikler

### 🎨 Tasarım
- **Minimalist UI** - Siyah-beyaz Patta tarzı temiz arayüz
- **Responsive Design** - Tüm ekran boyutlarında mükemmel görünüm
- **Smooth Animations** - Akıcı geçişler ve mikro animasyonlar
- **Bold Typography** - Archivo + Inter font kombinasyonu

### 🚀 Fonksiyonellik
- ✅ Ana sayfa (Banner slider, kategori filtreleme, ürün grid)
- ✅ Ürün listesi ve detay sayfaları
- ✅ Sepet yönetimi
- ✅ Kullanıcı auth (Login/Register)
- ✅ Profil ve sipariş geçmişi
- ✅ Favoriler sistemi
- ✅ Adres yönetimi

### 🔧 Teknik
- **State Management**: GetX
- **API Client**: Dio + Interceptors
- **Caching**: GetStorage
- **Image Loading**: CachedNetworkImage
- **Theme**: Light/Dark mode desteği

## 📁 Proje Yapısı

```
lib/
├── main.dart                      # Entry point
├── app.dart                       # Main app widget
│
├── core/                          # Core utilities
│   ├── api/
│   │   ├── api_client.dart       # Dio instance + interceptors
│   │   └── api_endpoints.dart    # API URLs
│   ├── theme/
│   │   ├── app_colors.dart       # Color palette
│   │   ├── app_text_styles.dart  # Typography
│   │   └── app_theme.dart        # Theme config
│   └── routes/
│       ├── app_routes.dart       # Route names
│       └── app_pages.dart        # GetX pages
│
├── features/                      # Feature modules
│   ├── home/
│   │   ├── models/
│   │   │   └── slider_model.dart
│   │   ├── controllers/
│   │   │   └── home_controller.dart
│   │   ├── screens/
│   │   │   └── home_screen.dart
│   │   └── widgets/
│   │       ├── banner_slider.dart
│   │       ├── product_card.dart
│   │       └── category_chip.dart
│   │
│   └── products/
│       ├── models/
│       │   └── product_model.dart
│       └── ...
│
└── shared/                        # Shared widgets
    └── widgets/
```

## 🚀 Kurulum

### 1. Gereksinimler
- Flutter SDK 3.0+
- Dart 3.0+
- Android Studio / VS Code
- iOS: Xcode 14+ (macOS)

### 2. Proje Kurulumu

```bash
# Projeyi klonla
git clone https://github.com/your-username/patta-shop.git
cd patta-shop

# Dependencies yükle
flutter pub get

# Uygulamayı çalıştır
flutter run
```

### 3. API Yapılandırması

`lib/core/api/api_endpoints.dart` dosyasında base URL'i güncelle:

```dart
class ApiEndpoints {
  static const String baseUrl = 'YOUR_API_URL'; // Buraya kendi API URL'inizi yazın
  ...
}
```

## 🎨 Tasarım Sistemi

### Renkler
```dart
Primary: #000000 (Siyah)
Background: #FFFFFF (Beyaz)
Gray Scale: #F5F5F5 → #171717
Accent: #DC2626 (Kırmızı)
```

### Tipografi
- **Display**: Archivo (Bold, 900-700)
- **Body**: Inter (Regular, 400-600)
- **Button**: Inter (SemiBold, 600)

### Bileşenler
- **Border Radius**: 8-12px
- **Spacing**: 4, 8, 12, 16, 20, 24px
- **Shadow**: Minimal (elevation: 0-2)

## 📱 Ekran Görüntüleri

### Ana Sayfa
- Banner slider
- Kategori filtreleme
- Ürün grid (2 columns)

### Ürün Detay
- Büyük ürün görseli
- Beden seçimi
- Fiyat ve indirim bilgisi
- "Add to Cart" butonu

### Sepet
- Ürün listesi
- Miktar kontrolü
- Toplam fiyat
- Checkout butonu

## 🔌 API Entegrasyonu

### Endpoints

```
Auth:
  POST /auth/login
  POST /auth/register
  POST /auth/refresh

Products:
  GET /products
  GET /products/:id
  GET /products/slug/:slug

Cart:
  GET /cart
  POST /cart/items
  PATCH /cart/items/:id
  DELETE /cart/items/:id

User:
  GET /users/me/profile
  PATCH /users/me/profile
```

## 🧪 Test

```bash
# Unit tests
flutter test

# Widget tests
flutter test test/widget_test.dart

# Integration tests
flutter drive --target=test_driver/app.dart
```

## 📦 Build

### Android APK
```bash
flutter build apk --release
```

### iOS IPA
```bash
flutter build ios --release
```

## 🤝 Katkıda Bulunma

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Commit yapın (`git commit -m 'Add amazing feature'`)
4. Push edin (`git push origin feature/amazing-feature`)
5. Pull Request açın

## 📄 Lisans

Bu proje MIT lisansı altında lisanslanmıştır. Detaylar için [LICENSE](LICENSE) dosyasına bakın.

## 👨‍💻 Geliştirici

Turgut Bros Cloud - [@turgutbros](https://github.com/turgutbros-cloud)

## 🙏 Teşekkürler

- [Patta](https://patta.nl) - Tasarım ilhamı
- [Flutter](https://flutter.dev) - Framework
- [GetX](https://pub.dev/packages/get) - State management
- [Dio](https://pub.dev/packages/dio) - HTTP client

---

**Made with ❤️ and Flutter**
