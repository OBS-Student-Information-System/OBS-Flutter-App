# Features Directory

Uygulamanın işlevsel modülleri (Feature-First Architecture).

Her klasör (auth, grades, home vb.) aslında o özelliğin mini bir uygulaması gibidir ve şu katmanlardan oluşur:

1.  **`data/`**: Veri katmanı.
    *   **Repository:** Veriyi yönetir API'den çeker, Hive'a cache'ler.
    *   **DTO (Data Transfer Objects):** API'den gelen ham veriyi modeller.
2.  **`domain/`**: İş mantığı ve Modeller.
    *   **Model:** Uygulamanın kullandığı saf Dart objeleri (örn: `Grade`, `User`).
3.  **`presentation/`**: Kullanıcı arayüzü.
    *   **Screens:** Sayfalar (LoginScreen, GradesScreen).
    *   **Widgets:** O sayfaya özel, tekrar kullanılabilir parçalar.
    *   **Controllers:** State management (Riverpod Notifier'lar).

## Özellikler

### `auth/` (Kimlik Doğrulama)
*   Giriş ekranı ve "Quick Login" (Hızlı Giriş) özelliği.
*   Stateful Cookie yönetimi (Backend ile Session paylaşımı).
*   **Quick Login:** Şifreyi yerelde (Hive) saklayarak sonraki açılışlarda hızlı giriş sağlar.

### `grades/` (Not Görüntüleme)
*   **Stale-While-Revalidate:** Kullanıcı notlar sayfasına girdiğinde;
    1.  Varsa önce Hive'daki cache verisi gösterilir (Anında açılış).
    2.  Arka planda Backend'e istek atılır.
    3.  Backend cevap verirse cache güncellenir ve UI yenilenir.
    4.  Yeni not varsa (cache ile fark varsa) kullanıcıya belirtilir.
*   **Offline Mode:** İnternet olmasa bile son çekilen notlar görüntülenebilir.
