# OBS Flutter Source Code

Bu klasör, uygulamanın tüm kaynak kodlarını içerir. Proje **Feature-Based** bir mimariye ve **Riverpod** ile State Management yapısına sahiptir.

## Klasör Yapısı

*   **`core/`**: Uygulamanın çekirdek bileşenleri. Tema, Ağ katmanı, Sabitler, Yapılandırma.
*   **`features/`**: Uygulamanın özellik bazlı modülleri. Her özellik kendi içinde `data`, `domain` ve `presentation` katmanlarına ayrılır.
*   **`l10n/`**: Yerelleştirme (Localization) dosyaları.
*   **`main.dart`**: Uygulamanın giriş noktası.

## Mimari Prensipler

1.  **Repository Pattern:** Veri erişimi (Data Access) UI'dan soyutlanmıştır. UI, Repository'nin veriyi nereden getirdiğini (Cache, API, Mock) bilmez.
2.  **Stale-While-Revalidate:** Özellikle `GradesRepository` tarafında uygulanan bu desen ile, kullanıcı önce önbellekteki veriyi görür, arka planda veri güncellenir.
3.  **Dependency Injection:** `flutter_riverpod` kullanılarak bağımlılıklar yönetilir.
