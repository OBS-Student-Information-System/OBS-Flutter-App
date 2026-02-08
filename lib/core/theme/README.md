# 🎨 Theme Engine v2.0

Bu klasör, OBS Multi-Tenant projesinin **dinamik tema sistemini** içerir. Üniversitelerin (tenant) kurumsal renklerini ve branding öğelerini, mobil uygulamanın UX standartlarını bozmadan sisteme entegre eder.

---

## 📁 Dosya Yapısı

```
core/theme/
├── README.md                  # Bu dosya
├── theme_config.dart          # Config modelleri (ThemeConfig, ColorPalette, ShapeConfig)
├── color_utils.dart           # Renk manipülasyon araçları (HSL, kontrast hesaplama)
├── theme_generator.dart       # ThemeData üretici (slot-based fallback sistemi)
└── theme_provider.dart        # Riverpod provider
```

---

## 🔧 Nasıl Çalışır?

### 1. **Config Yükleme** (`tenant_config_provider.dart`)
Uygulama açıldığında, build zamanında kopyalanan `assets/config/tenant.json` dosyası okunur:

```json
{
  "theme_config": {
    "palette": {
      "primary": "#262F59",    // ZORUNLU
      "secondary": "#12A7CD",  // Opsiyonel
      "accent": "#EF7F1A",     // Opsiyonel
      "neutral": "#727271",    // Opsiyonel
      "special": "#B99C71"     // Opsiyonel
    },
    "shapes": {
      "radius_base": 12
    }
  }
}
```

### 2. **Renk Paleti Üretimi** (`theme_generator.dart`)
**Slot-Based Fallback Mekanizması:**
- `primary` → Config'den gelir (zorunlu)
- `secondary` → Config'den gelir VEYA primary'nin %30 açığı hesaplanır
- `accent` → Config'den gelir VEYA primary'nin tamamlayıcı rengi (180° hue rotation)
- `neutral` → Config'den gelir VEYA standart gri (`#6B7280`)
- `special` → Config'den gelir VEYA standart gold (`#FFD700`)

### 3. **Kontrast Hesaplama** (`color_utils.dart`)
**WCAG Accessibility Standardı:**
Her renkli arka plan için otomatik olarak beyaz veya siyah yazı rengi hesaplanır:

```dart
// Luminance > 0.5 → Açık zemin → Siyah yazı
// Luminance ≤ 0.5 → Koyu zemin → Beyaz yazı
final onPrimary = ColorUtils.getContrastColor(primaryColor);
```

**Formül:**
```
L = 0.2126×R + 0.7152×G + 0.0722×B
```

### 4. **Semantic Tokenlar**
UI bileşenleri **asla HEX kod kullanmaz**. Sadece anlamsal isimler:

**Marka Renkleri:**
- `colorScheme.primary` → Ana buton, header, aktif tab
- `colorScheme.secondary` → Linkler, outline butonlar
- `colorScheme.tertiary` → FAB, aksiyon butonları (accent)

**Sabit UX Renkleri:**
- `colorScheme.surface` → Kartlar, modal pencereler
- `colorScheme.success` → Başarı mesajları (#10B981)
- `colorScheme.error` → Hata mesajları (#EF4444)
- `colorScheme.warning` → Uyarılar (#F59E0B)

**Erişim (Extension):**
```dart
Theme.of(context).colorScheme.special  // Gold renk (yüksek notlar)
Theme.of(context).colorScheme.neutral  // Gri (pasif ikonlar)
```

---

## 🚀 Kullanım

### Widget'larda Tema Kullanımı
```dart
ElevatedButton(
  onPressed: () {},
  child: Text('Giriş Yap'), // Yazı rengi otomatik (onPrimary)
  // Buton rengi otomatik primary (ThemeData'dan)
);

Text(
  'Açıklama',
  style: TextStyle(
    color: Theme.of(context).colorScheme.textSecondary,
  ),
);

Card(
  // Border radius otomatik (config.shapes.medium)
  child: ...
);
```

### Özel Renk Erişimi
```dart
final specialColor = Theme.of(context).colorScheme.special;
final neutralGray = Theme.of(context).colorScheme.neutral;
```

---

## 🎨 Renk Manipülasyonu

`color_utils.dart` içindeki utility fonksiyonları:

```dart
// Rengi açma
ColorUtils.lighten(primaryColor, 0.2); // %20 açık

// Rengi koyulaştırma
ColorUtils.darken(primaryColor, 0.2); // %20 koyu

// Tamamlayıcı renk (color wheel'de 180° karşı)
ColorUtils.getComplementary(primaryColor);

// HEX'ten Color'a dönüşüm
ColorUtils.hexToColor("#262F59");

// Kontrast renk hesaplama (beyaz veya siyah)
ColorUtils.getContrastColor(backgroundColor);
```

---

## 🔍 Validation (Test)

Tema motorunu test etmek için:

1. **Renk Kodlarını Değiştir:**
   `assets/config/tenant.json` dosyasındaki renkleri değiştir.

2. **Hot Reload:**
   Uygulamayı yeniden başlat (Hot Reload tema değişikliklerini yansıtmaz, hot restart gerekir).

3. **Görsel Kontrol:**
   - Login butonunun rengi `primary` mi?
   - Buton üzerindeki yazı okunabiliyor mu? (Kontrast yeterli mi?)
   - İkincil butonlar `secondary` renginde mi?

4. **Edge Case Test:**
   - `secondary` veya `accent` renklerini config'den **sil**, fallback sistemi çalışıyor mu?
   - Çok açık bir `primary` renk ver (örn: `#FFFFFF`), yazı rengi siyaha dönüyor mu?

---

## 📝 Yeni Tenant Ekleme

1. `OBS-Configs/tenants/new_tenant.json` dosyasını oluştur
2. En az `primary` rengini tanımla (diğerleri opsiyonel)
3. Build zamanında `assets/config/tenant.json` olarak kopyala
4. `flutter run` ile uygulamayı çalıştır

Detaylı bilgi için: `OBS-Docs/Project_Architecture.md`

---

## ⚠️ Dikkat Edilmesi Gerekenler

1. **primary renk zorunludur** - Yoksa uygulama hata verir
2. **Renk kodları HEX formatında olmalı** - `#RRGGBB` (7 karakter)
3. **Tema değişiklikleri hot reload ile yansımaz** - Hot restart gerekir
4. **Config dosyası build zamanında belirlenir** - Runtime'da tenant değiştirilemez

---

## 🔗 İlgili Dosyalar

- `../config/tenant_config_provider.dart` → JSON loader
- `../../main.dart` → Tema uygulaması
- `OBS-Configs/tenants/mtu.json` → MTU örnek config
- `OBS-Docs/UI-UX/Theme_Engine_Arch.md` → Detaylı mimari döküman

---

> **Not:** Bu sistem, üniversitelerin kurumsal kimliğini korurken, kullanıcı deneyimini (erişilebilirlik, tutarlılık) garanti altına alır. Hiçbir tenant'ın renk seçimi, uygulamayı kullanılamaz hale getiremez.
