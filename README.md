# OBS Mobil - Öğrenci Bilgi Sistemi

![Flutter](https://img.shields.io/badge/Flutter-3.19+-02569B?logo=flutter)
![Python](https://img.shields.io/badge/Backend-Python-3776AB?logo=python)
![Lisans](https://img.shields.io/badge/License-MIT-blue.svg)
![Durum](https://img.shields.io/badge/Status-Beta-orange)

**Öğrenci Bilgi Sistemi için modern, hızlı ve ileride çevrimdışı da çalışacak (Offline-First) mobil arayüz.**

> **YASAL UYARI:** Bu uygulamanın geliştirilmesine Malatya Turgut Özal Üniversitesi Dijital Dönüşüm Ofisinde, İŞKUR Gençlik Programı kapsamında başlandı. Baştan itibaren farklı üniversitelere uyarlanabilecek şekilde tasarlandı. Üniversite uygulamayı kullanıma almadı; şu an kişisel bir proje. Üniversitenin resmi uygulaması değildir ve üniversite tarafından desteklenmez. Uygulama, OBS sisteminden verileri çekip daha okunaklı gösteren bir aracıdan ibarettir.

---

## Neden OBS Mobil?

Telefondan OBS'ye girmek eziyet. Sürekli zoom yap, sayfanın yüklenmesini bekle, çok küçük butonlara dokunmaya çalış falan, bu uygulama bu süreci hızlandırmak için var.

**Ne İşe Yarar?**
*   **Hızlı Erişim:** Telefondan rahatça notlara, ders programına bakmak için.
*   **Çevrimdışı Mod (Yakında):** Şu an her girişte internet gerekiyor ama sonraki sürümde bir kere girdikten sonra internetin olmasa da son verileri görebileceksin.
*   **Modern Arayüz:** Karışık tablolar yerine düzgün listeler.

---

## Özellikler

### Giriş Sistemi
*   **Beni Hatırla:** Öğrenci numaranı ve şifreni ***telefonuna*** kaydeder. Bu her girişte otomatik olur; kapatma seçeneği yok, çıkış yapınca da silinmez. Silmek için Ayarlar'dan yerel verileri temizle. Şifre telefonda şifrelenmeden saklanır.
*   **Pratik Giriş:** Bilgilerin kayıtlıysa, uygulamayı açtığında sadece Captcha kodunu girmen yeterli.
*   **Güvenlik:** Şifren doğrudan üniversiteye gitmez. Önce Vercel'deki aracı sunucuya, oradan OBS'ye gider. Yol boyunca bağlantı HTTPS ile şifrelidir, ama aracı sunucu giriş yapabilmek için şifreni açık haliyle görür. Sunucu şifreni kaydetmez.

### Akademik
*   **Notlar:** Vize, final notların ve harf karşılıkları.
*   **Ders Programı:** Hangi gün hangi ders var, hoca kim, hangi sınıf.
*   **Transkript:** Bütün ders geçmişin ve ortalamaların.
*   **Akademik Takvim:** Sınavlar ne zaman, tatiller ne zaman. (Okulun obs'ye girdiği takvim çok küçük, bu kısım detaylı değil o yüzden.)

### Kampüs
*   **Yemek Listesi:** O günün yemek menüsü. Aylık menü sadece .docx formatında verilmiş. Uğraşamam ona ya.

---

## Roadmap / Gelecek Sürüm Hedefleri

Şu an Beta aşamasında olduğu için bazı eksikler var, sonraki güncellemelerde şunlar gelecek:

*   [ ] **Tam Çevrimdışı Mod:** İnternet yokken giriş ekranını atlayıp direkt son verileri gösterme özelliği.
*   [ ] **Karanlık Mod Düzenlemesi:** Dark mode şu an biraz bozuk, renkler gözden geçirilecek.
*   [ ] **Bildirimler:** Yeni not girildiğinde bildirim gelmesi.

---

## Güvenlik Meselesi "Verilerime Ne Oluyor?"

Sistem şöyle çalışıyor:

1.  **Veritabanı Yok:** Benim verileri depoladığım bir veritabanım yok.
2.  **Aracı Sistem:** Uygulama, Vercel üzerinde çalışan ufak bir Python koduna (Scraper) istek atıyor. Bu kod, senin yerine OBS'ye girip oradaki HTML tabloyu alıp, uygulamanın anlayacağı düzgün veriye çevirip sana geri yolluyor.
3.  **Kayıt Yok:** Aradaki Python kodu şifreni ve notlarını bir yere kaydetmiyor. Ama giriş denemelerinde öğrenci numaran ve OBS'nin oturum anahtarı içerebilen yönlendirme adresi sunucunun günlük kayıtlarına (log) yazılıyor.
4.  **Telefonunda:** Notların ve diğer verilerin senin telefonunun hafızasında, şifrelenmeden saklanıyor. Telefonun yedeklemesi açıksa bu veriler (şifren dahil) buluta yedeklenebilir. Uygulama ayrıca oturum çerezlerini telefonun günlük kayıtlarına yazıyor.

Kodlar açık kaynak, inceleyebilir veya yapay zekaya inceletebilirsin. Kendin build almak istersen aşağıda nasıl yapabileceğini anlattım.

---

## Teknik Bilgiler & Kurulum

Uygulamanın Backend tarafı (Python Scraper) Vercel üzerinde çalışıyor, yani senin ayrıca bir sunucu kurmana gerek yok. Uygulamayı derleyip telefonuna atman yeterli.

### Backend
Backend aslında sadece bir **Web Scraper**. Python ve `BeautifulSoup` kullanıldı. Django falan yok, dümdüz Python scripti. Merak eden `OBS-Django-Backend` (adı Django, içeriği şimdilik saf python) reposuna bakabilir. Okul "Olur" derse Django ile sıfırdan Backend geliştireceğim.

---

### Nasıl Kurarım? (Flutter)

Eğer kodu kendin derlemek istiyorsan:

1.  **Flutter SDK**'nın kurulu olduğundan emin ol.
2.  Projeyi indir:
    ```bash
    git clone https://github.com/OBS-Student-Information-System/OBS-Flutter-App.git
    cd OBS-Flutter-App
    ```
3.  Paketleri yükle:
    ```bash
    flutter pub get
    ```
4.  Kod üretimini çalıştır (Riverpod vs. için lazım):
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
5.  Config Ayarı:
    `assets/config/tenant.json` dosyasında `api_base_url` kısmına çalışan backend adresini yazman gerek (Vercel linki veya localde çalıştırıyorsan local IP).
6.  Çalıştır:
    ```bash
    flutter run
    ```
7.  APK Almak için:
    ```bash
    flutter build apk --release
    ```

Sorun olursa bana da ulaşabilirsin.
---

## 🤝 Destek

Bir hata bulursan veya "Şunu da ekle" dersen bana ulaşabilirsin, issue açabilirsin. Kendin bir özellik ekleyip, bug çözüp vs. pull request açabilirsin. Proje resmi değil, ve geliştirme aşamasının başlarında, beklentini düşük tutmak faydalı olabilir.
