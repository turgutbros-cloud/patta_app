# 🚀 Patta Shop - Başlangıç Rehberi

## 📋 Dosya Yapısı

Tüm dosyalar oluşturuldu! İşte yapınız:

```
patta_shop/
├── lib/
│   ├── main.dart                              ✅ HAZIR
│   ├── app.dart                               ✅ HAZIR
│   │
│   ├── core/
│   │   ├── api/
│   │   │   ├── api_client.dart               ✅ HAZIR (Interceptor + Refresh)
│   │   │   └── api_endpoints.dart            ✅ HAZIR (Tüm endpoint'ler)
│   │   ├── theme/
│   │   │   ├── app_colors.dart               ✅ HAZIR (Minimalist palette)
│   │   │   ├── app_text_styles.dart          ✅ HAZIR (Archivo + Inter)
│   │   │   └── app_theme.dart                ✅ HAZIR (Light/Dark)
│   │   └── routes/
│   │       ├── app_routes.dart               ✅ HAZIR
│   │       └── app_pages.dart                ✅ HAZIR
│   │
│   └── features/
│       ├── home/
│       │   ├── models/
│       │   │   └── slider_model.dart         ✅ HAZIR
│       │   ├── controllers/
│       │   │   └── home_controller.dart      ✅ HAZIR (API connected)
│       │   ├── screens/
│       │   │   └── home_screen.dart          ✅ HAZIR (Patta design)
│       │   └── widgets/
│       │       ├── banner_slider.dart        ✅ HAZIR
│       │       ├── product_card.dart         ✅ HAZIR
│       │       └── category_chip.dart        ✅ HAZIR
│       │
│       └── products/
│           └── models/
│               └── product_model.dart        ✅ HAZIR
│
├── pubspec.yaml                               ✅ HAZIR
└── README.md                                  ✅ HAZIR
```

---

## 🎯 Adım 1: Projeyi Oluştur

### Terminal'de:
```bash
# Yeni Flutter projesi oluştur
flutter create patta_shop
cd patta_shop

# Oluşturduğum dosyaları proje klasörüne kopyala
# (İndirdiğiniz dosyaları tek tek yerleştirin)
```

---

## 📦 Adım 2: Dependencies Yükle

### pubspec.yaml'ı kopyaladıktan sonra:
```bash
flutter pub get
```

**Kullandığımız paketler:**
- ✅ `get` - State management
- ✅ `get_storage` - Local storage
- ✅ `dio` - HTTP client
- ✅ `google_fonts` - Archivo + Inter fonts
- ✅ `cached_network_image` - Image caching
- ✅ `carousel_slider` - Banner slider
- ✅ `flutter_animate` - Animations
- ✅ `shimmer` - Loading skeletons

---

## 🔧 Adım 3: API Yapılandırması

### `lib/core/api/api_endpoints.dart` dosyasını aç:

```dart
class ApiEndpoints {
  // ⚠️ Burayı kendi IP'nizle değiştirin
  static const String baseUrl = 'http://192.168.1.2:4000';
  
  // Veya localhost (Android emulator)
  // static const String baseUrl = 'http://10.0.2.2:4000';
  
  // Veya production URL
  // static const String baseUrl = 'https://api.yourapp.com';
  ...
}
```

**Android Emulator için:**
- Localhost → `http://10.0.2.2:4000`
- Kendi IP → `http://192.168.x.x:4000`

**iOS Simulator için:**
- Localhost → `http://localhost:4000`
- Kendi IP → `http://192.168.x.x:4000`

---

## ▶️ Adım 4: Uygulamayı Çalıştır

```bash
# Clean build
flutter clean
flutter pub get

# Run
flutter run
```

**İlk çalıştırmada:**
- ✅ API Client başlatılacak
- ✅ Interceptor'lar kurulacak
- ✅ Ana sayfa açılacak
- ✅ Sliders + Products çekilmeye çalışılacak

---

## 🧪 Adım 5: Test Edin

### A) Backend'iniz Çalışıyor mu?

Terminal'de:
```bash
curl http://192.168.1.2:4000/products
```

Eğer hata alırsanız → Backend'i başlatın!

### B) Uygulamada Console'a Bakın

```
🚀 ====== PATTA SHOP STARTING ======
✅ API Client initialized
🌐 [GET] /sliders
✅ [200] /sliders
✅ Loaded 3 sliders
🌐 [GET] /products
✅ [200] /products
✅ Loaded 10 featured products
```

---

## 🎨 Adım 6: UI Kontrol

### Ana Sayfa Bileşenleri:
1. **App Bar** - Logo, search, cart icons
2. **Kategori Chip'leri** - Horizontal scroll
3. **Banner Slider** - Auto-play carousel
4. **Ürün Grid** - 2 columns, responsive

### Beklenen Davranış:
- ✅ Banner slider otomatik kayıyor
- ✅ Kategorilere tıklanınca vurgu değişiyor
- ✅ Ürün kartlarına tıklanınca detay sayfasına gidiyor (TODO)
- ✅ Pull-to-refresh çalışıyor
- ✅ Loading gösteriliyor

---

## 🐛 Sorun Giderme

### Hata 1: "Failed to load sliders/products"
**Çözüm:**
- Backend çalışıyor mu kontrol et
- API URL'i doğru mu?
- Network permissions var mı? (`AndroidManifest.xml`)

### Hata 2: "Image not loading"
**Çözüm:**
- `primaryImage` field'ı full URL olmalı
- Örnek: `http://192.168.1.2:4000/uploads/product.jpg`
- API response'u kontrol et

### Hata 3: "401 Unauthorized"
**Çözüm:**
- Token yok veya expired
- Login ekranını ekle (sonraki adım)
- Guest mode için public endpoint'leri kontrol et

---

## 📝 Sıradaki Adımlar

### Faz 1: Ürün Detay Sayfası (Öncelik: ⭐⭐⭐)
```
features/products/
  ├── screens/
  │   └── product_detail_screen.dart
  ├── controllers/
  │   └── product_detail_controller.dart
  └── widgets/
      ├── size_selector.dart
      └── add_to_cart_button.dart
```

### Faz 2: Sepet (Öncelik: ⭐⭐⭐)
```
features/cart/
  ├── models/
  │   └── cart_model.dart
  ├── controllers/
  │   └── cart_controller.dart
  ├── screens/
  │   └── cart_screen.dart
  └── widgets/
      └── cart_item_card.dart
```

### Faz 3: Auth (Öncelik: ⭐⭐)
```
features/auth/
  ├── models/
  │   └── user_model.dart
  ├── controllers/
  │   └── auth_controller.dart
  ├── screens/
  │   ├── login_screen.dart
  │   └── register_screen.dart
  └── middleware/
      └── auth_middleware.dart
```

### Faz 4: Profil & Siparişler (Öncelik: ⭐)
```
features/profile/
  ├── screens/
  │   ├── profile_screen.dart
  │   └── orders_screen.dart
  └── ...
```

---

## ✅ Test Listesi

- [ ] Ana sayfa yükleniyor
- [ ] Banner slider çalışıyor
- [ ] Ürünler görünüyor
- [ ] Pull-to-refresh çalışıyor
- [ ] Ürün kartlarına tıklanabiliyor
- [ ] Loading indicator'lar gösteriliyor
- [ ] Error handling çalışıyor
- [ ] Dark mode çalışıyor (Settings'ten)

---

## 💡 Notlar

### API Response Format
**Sliders:**
```json
[
  {
    "id": "1",
    "title": "NEW ARRIVALS",
    "subtitle": "Spring Collection 2024",
    "imageUrl": "http://...",
    "order": 0
  }
]
```

**Products:**
```json
[
  {
    "id": "1",
    "name": "Patta Script Logo Sport Socks",
    "slug": "patta-script-logo-sport-socks",
    "price": 20.00,
    "compareAtPrice": 25.00,
    "primaryImage": "http://...",
    "stockQuantity": 10
  }
]
```

### Önemli!
- ✅ Her API çağrısında console log var
- ✅ Error handling her yerde mevcut
- ✅ Token refresh otomatik çalışıyor
- ✅ Responsive tasarım (tüm ekranlar)

---

## 🚀 Başarılar!

Sorularınız olursa:
1. Console log'larına bakın (🌐 🔑 ✅ ❌)
2. Network inspector'ı kontrol edin
3. API response'larını kontrol edin

**Şimdi uygulamayı çalıştırıp test edin!** 🎉
