import 'package:hive/hive.dart';

part 'student_file_entity.g.dart';

// ---------------------------------------------------------------------------
// Top-level entity stored in Hive (typeId: 9)
// Sub-lists are stored as JSON-encoded strings to keep the Hive adapter
// simple and avoid registering 17+ individual TypeAdapters.
// ---------------------------------------------------------------------------

@HiveType(typeId: 9)
class StudentFileEntity {
  @HiveField(0)
  final GenelBilgilerEntity genelBilgiler;

  @HiveField(1)
  final List<EgitimBilgisiEntity> egitimBilgileri;

  @HiveField(2)
  final List<CezaBilgisiEntity> cezaBilgileri;

  @HiveField(3)
  final List<HazirlikDurumuEntity> hazirlikDurumu;

  @HiveField(4)
  final List<BursVeBelgeEntity> bursVeBelgeler;

  @HiveField(5)
  final List<KulupToplulukEtkEntity> kulupToplulukEtk;

  @HiveField(6)
  final List<DigerBilgilerEtkEntity> digerBilgilerEtk;

  @HiveField(7)
  final List<KayitDondurmaEntity> kayitDondurma;

  @HiveField(8)
  final List<OnurYuksekOnurEntity> onurYuksekOnur;

  @HiveField(9)
  final List<YonetimKuruluKararEntity> yonetimKuruluKarar;

  @HiveField(10)
  final List<SeminerBilgisiEntity> seminerBilgileri;

  @HiveField(11)
  final List<YeterlilikBilgisiEntity> yeterlilikBilgileri;

  @HiveField(12)
  final List<ProjeBilgisiEntity> projeBilgileri;

  @HiveField(13)
  final List<TezBilgisiEntity> tezBilgileri;

  @HiveField(14)
  final List<ArastirmaRaporuEntity> arastirmaRaporlari;

  @HiveField(15)
  final List<TezIzlemeSinaviEntity> tezIzlemeSinavlari;

  @HiveField(16)
  final List<TezSavunmaSinaviEntity> tezSavunmaSinavlari;

  @HiveField(17)
  final DateTime? fetchedAt;

  const StudentFileEntity({
    required this.genelBilgiler,
    required this.egitimBilgileri,
    required this.cezaBilgileri,
    required this.hazirlikDurumu,
    required this.bursVeBelgeler,
    required this.kulupToplulukEtk,
    required this.digerBilgilerEtk,
    required this.kayitDondurma,
    required this.onurYuksekOnur,
    required this.yonetimKuruluKarar,
    required this.seminerBilgileri,
    required this.yeterlilikBilgileri,
    required this.projeBilgileri,
    required this.tezBilgileri,
    required this.arastirmaRaporlari,
    required this.tezIzlemeSinavlari,
    required this.tezSavunmaSinavlari,
    this.fetchedAt,
  });
}

// ---------------------------------------------------------------------------
// 0. Genel Bilgiler
// ---------------------------------------------------------------------------

@HiveType(typeId: 10)
class GenelBilgilerEntity {
  @HiveField(0)
  final String programNormalAzamiSure;
  @HiveField(1)
  final String capKaydi;
  @HiveField(2)
  final String kayitTarihiOgrenciSinif;
  @HiveField(3)
  final String yanDalKaydi;
  @HiveField(4)
  final String okuduguYil;
  @HiveField(5)
  final String cezaDurumu;
  @HiveField(6)
  final String yeniKanunaGore;
  @HiveField(7)
  final String kayitDondurma;
  @HiveField(8)
  final String aktifDonemDersKayitSayisi;
  @HiveField(9)
  final String katkiOgrenimUcreti;
  @HiveField(10)
  final String tezSeminerSayisi;
  @HiveField(11)
  final String degisimProgramiKs;

  const GenelBilgilerEntity({
    required this.programNormalAzamiSure,
    required this.capKaydi,
    required this.kayitTarihiOgrenciSinif,
    required this.yanDalKaydi,
    required this.okuduguYil,
    required this.cezaDurumu,
    required this.yeniKanunaGore,
    required this.kayitDondurma,
    required this.aktifDonemDersKayitSayisi,
    required this.katkiOgrenimUcreti,
    required this.tezSeminerSayisi,
    required this.degisimProgramiKs,
  });

  Map<String, dynamic> toDisplayMap() => {
        'Program Normal/Azami Süre': programNormalAzamiSure,
        'ÇAP Kaydı': capKaydi,
        'Kayıt Tarihi / Öğrenci Sınıfı': kayitTarihiOgrenciSinif,
        'Yan Dal Kaydı': yanDalKaydi,
        'Okuduğu Yıl': okuduguYil,
        'Ceza Durumu': cezaDurumu,
        'Yeni Kanuna Göre': yeniKanunaGore,
        'Kayıt Dondurma': kayitDondurma,
        'Aktif Dönem Ders Kayıt Sayısı': aktifDonemDersKayitSayisi,
        'Katkı/Öğrenim Ücreti': katkiOgrenimUcreti,
        'Tez/Seminer Sayısı': tezSeminerSayisi,
        'Değişim Programı (KS)': degisimProgramiKs,
      };
}

// ---------------------------------------------------------------------------
// 1. Eğitim Bilgileri
// ---------------------------------------------------------------------------

@HiveType(typeId: 11)
class EgitimBilgisiEntity {
  // Actual OBS columns: Seviye, Eğitim Tipi, Okul Adı,
  // Baş.Tar., Bit.Tar., Derece, Ort, Açıklama, Not Sistemi, Alanı, Diploma No
  @HiveField(0)
  final String seviye;
  @HiveField(1)
  final String egitimTipi;
  @HiveField(2)
  final String okulAdi;
  @HiveField(3)
  final String basTar;
  @HiveField(4)
  final String bitTar;
  @HiveField(5)
  final String derece;
  @HiveField(6)
  final String ort;
  @HiveField(7)
  final String aciklama;
  @HiveField(8)
  final String notSistemi;
  @HiveField(9)
  final String alani;
  @HiveField(10)
  final String diplomaNo;

  const EgitimBilgisiEntity({
    this.seviye = '',
    this.egitimTipi = '',
    this.okulAdi = '',
    this.basTar = '',
    this.bitTar = '',
    this.derece = '',
    this.ort = '',
    this.aciklama = '',
    this.notSistemi = '',
    this.alani = '',
    this.diplomaNo = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Seviye': seviye,
        'Eğitim Tipi': egitimTipi,
        'Okul Adı': okulAdi,
        'Başlangıç Tarihi': basTar,
        'Bitiş Tarihi': bitTar,
        'Derece': derece,
        'Ortalama': ort,
        'Açıklama': aciklama,
        'Not Sistemi': notSistemi,
        'Alanı': alani,
        'Diploma No': diplomaNo,
      };
}

// ---------------------------------------------------------------------------
// 2. Ceza Bilgileri
// ---------------------------------------------------------------------------

@HiveType(typeId: 12)
class CezaBilgisiEntity {
  @HiveField(0)
  final String cezaNedeni;
  @HiveField(1)
  final String kararSayisi;
  @HiveField(2)
  final String kararTarihi;
  @HiveField(3)
  final String ogretimYili;
  @HiveField(4)
  final String donemi;
  @HiveField(5)
  final String verilenCeza;
  @HiveField(6)
  final String aciklama;
  @HiveField(7)
  final String affedilmeNedeni;
  @HiveField(8)
  final String affedilmeTarihi;

  const CezaBilgisiEntity({
    this.cezaNedeni = '',
    this.kararSayisi = '',
    this.kararTarihi = '',
    this.ogretimYili = '',
    this.donemi = '',
    this.verilenCeza = '',
    this.aciklama = '',
    this.affedilmeNedeni = '',
    this.affedilmeTarihi = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Ceza Nedeni': cezaNedeni,
        'Karar Sayısı': kararSayisi,
        'Karar Tarihi': kararTarihi,
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Verilen Ceza': verilenCeza,
        'Açıklama': aciklama,
        'Affedilme Nedeni': affedilmeNedeni,
        'Affedilme Tarihi': affedilmeTarihi,
      };
}

// ---------------------------------------------------------------------------
// 3. Hazırlık Durumu
// ---------------------------------------------------------------------------

@HiveType(typeId: 13)
class HazirlikDurumuEntity {
  @HiveField(0)
  final String ogretimYili;
  @HiveField(1)
  final String donemi;
  @HiveField(2)
  final String dil;
  @HiveField(3)
  final String sinavTarihi;
  @HiveField(4)
  final String not1;
  @HiveField(5)
  final String not2;
  @HiveField(6)
  final String durum;
  @HiveField(7)
  final String seviye;
  @HiveField(8)
  final String kur;
  @HiveField(9)
  final String harfKodu;

  const HazirlikDurumuEntity({
    this.ogretimYili = '',
    this.donemi = '',
    this.dil = '',
    this.sinavTarihi = '',
    this.not1 = '',
    this.not2 = '',
    this.durum = '',
    this.seviye = '',
    this.kur = '',
    this.harfKodu = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Dil': dil,
        'Sınav Tarihi': sinavTarihi,
        'Not 1': not1,
        'Not 2': not2,
        'Durum': durum,
        'Seviye': seviye,
        'Kur': kur,
        'Harf Kodu': harfKodu,
      };
}

// ---------------------------------------------------------------------------
// 4. Burs ve Belgeler
// ---------------------------------------------------------------------------

@HiveType(typeId: 14)
class BursVeBelgeEntity {
  @HiveField(0)
  final String bursTuruBelgeTuru;
  @HiveField(1)
  final String bursuVerenBelgeTuru;
  @HiveField(2)
  final String baslangicTarihi;
  @HiveField(3)
  final String bitisTarihi;
  @HiveField(4)
  final String sureAy;
  @HiveField(5)
  final String miktar;
  @HiveField(6)
  final String aciklama;

  const BursVeBelgeEntity({
    this.bursTuruBelgeTuru = '',
    this.bursuVerenBelgeTuru = '',
    this.baslangicTarihi = '',
    this.bitisTarihi = '',
    this.sureAy = '',
    this.miktar = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Burs Türü / Belge Türü': bursTuruBelgeTuru,
        'Bursu Veren / Belge Türü': bursuVerenBelgeTuru,
        'Başlangıç Tarihi': baslangicTarihi,
        'Bitiş Tarihi': bitisTarihi,
        'Süre (Ay)': sureAy,
        'Miktar': miktar,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 5. Kulüp/Topluluk Etkinlikleri
// ---------------------------------------------------------------------------

@HiveType(typeId: 15)
class KulupToplulukEtkEntity {
  @HiveField(0)
  final String kulupAdi;
  @HiveField(1)
  final String uyeTarihi;
  @HiveField(2)
  final String ayrilmaTarihi;
  @HiveField(3)
  final String gorev;
  @HiveField(4)
  final String aciklama;

  const KulupToplulukEtkEntity({
    this.kulupAdi = '',
    this.uyeTarihi = '',
    this.ayrilmaTarihi = '',
    this.gorev = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Kulüp Adı': kulupAdi,
        'Üye Tarihi': uyeTarihi,
        'Ayrılma Tarihi': ayrilmaTarihi,
        'Görev': gorev,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 6. Diğer Bilgiler ve Etkinlikler
// ---------------------------------------------------------------------------

@HiveType(typeId: 16)
class DigerBilgilerEtkEntity {
  @HiveField(0)
  final String turu;
  @HiveField(1)
  final String bilgi;
  @HiveField(2)
  final String seviyesi;
  @HiveField(3)
  final String tarih;
  @HiveField(4)
  final String belge;
  @HiveField(5)
  final String belgeVerilisTarihi;
  @HiveField(6)
  final String kurum;
  @HiveField(7)
  final String aciklama;

  const DigerBilgilerEtkEntity({
    this.turu = '',
    this.bilgi = '',
    this.seviyesi = '',
    this.tarih = '',
    this.belge = '',
    this.belgeVerilisTarihi = '',
    this.kurum = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Türü': turu,
        'Bilgi': bilgi,
        'Seviyesi': seviyesi,
        'Tarih': tarih,
        'Belge': belge,
        'Belge Veriliş Tarihi': belgeVerilisTarihi,
        'Kurum': kurum,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 7. Kayıt Dondurma
// ---------------------------------------------------------------------------

@HiveType(typeId: 17)
class KayitDondurmaEntity {
  @HiveField(0)
  final String nedeni;
  @HiveField(1)
  final String ogretimYili;
  @HiveField(2)
  final String donemi;
  @HiveField(3)
  final String sure;
  @HiveField(4)
  final String kararTarihi;
  @HiveField(5)
  final String kararSayisi;
  @HiveField(6)
  final String aciklama;

  const KayitDondurmaEntity({
    this.nedeni = '',
    this.ogretimYili = '',
    this.donemi = '',
    this.sure = '',
    this.kararTarihi = '',
    this.kararSayisi = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Nedeni': nedeni,
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Süre': sure,
        'Karar Tarihi': kararTarihi,
        'Karar Sayısı': kararSayisi,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 8. Onur / Yüksek Onur
// ---------------------------------------------------------------------------

@HiveType(typeId: 18)
class OnurYuksekOnurEntity {
  @HiveField(0)
  final String ogretimYili;
  @HiveField(1)
  final String donemi;
  @HiveField(2)
  final String onurDurumu;
  @HiveField(3)
  final String kararTarih;
  @HiveField(4)
  final String kararSayi;

  const OnurYuksekOnurEntity({
    this.ogretimYili = '',
    this.donemi = '',
    this.onurDurumu = '',
    this.kararTarih = '',
    this.kararSayi = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Onur Durumu': onurDurumu,
        'Karar Tarih': kararTarih,
        'Karar Sayı': kararSayi,
      };
}

// ---------------------------------------------------------------------------
// 9. Yönetim Kurulu Kararları
// ---------------------------------------------------------------------------

@HiveType(typeId: 19)
class YonetimKuruluKararEntity {
  @HiveField(0)
  final String kararTarihi;
  @HiveField(1)
  final String kararSayisi;
  @HiveField(2)
  final String karariVerenKurum;
  @HiveField(3)
  final String turu;
  @HiveField(4)
  final String ilgiliMakamOrgAd;
  @HiveField(5)
  final String konusuVeOzeti;

  const YonetimKuruluKararEntity({
    this.kararTarihi = '',
    this.kararSayisi = '',
    this.karariVerenKurum = '',
    this.turu = '',
    this.ilgiliMakamOrgAd = '',
    this.konusuVeOzeti = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Karar Tarihi': kararTarihi,
        'Karar Sayısı': kararSayisi,
        'Kararı Veren Kurum': karariVerenKurum,
        'Türü': turu,
        'İlgili Makam/Org. Adı': ilgiliMakamOrgAd,
        'Konusu ve Özeti': konusuVeOzeti,
      };
}

// ---------------------------------------------------------------------------
// 10. Seminer Bilgileri
// ---------------------------------------------------------------------------

@HiveType(typeId: 20)
class SeminerBilgisiEntity {
  @HiveField(0)
  final String seminerKonusu;
  @HiveField(1)
  final String tarih;
  @HiveField(2)
  final String ogretimYili;
  @HiveField(3)
  final String donem;
  @HiveField(4)
  final String durumu;
  @HiveField(5)
  final String aciklama;

  const SeminerBilgisiEntity({
    this.seminerKonusu = '',
    this.tarih = '',
    this.ogretimYili = '',
    this.donem = '',
    this.durumu = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Seminer Konusu': seminerKonusu,
        'Tarih': tarih,
        'Öğretim Yılı': ogretimYili,
        'Dönem': donem,
        'Durumu': durumu,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 11. Yeterlilik Bilgileri
// ---------------------------------------------------------------------------

@HiveType(typeId: 21)
class YeterlilikBilgisiEntity {
  @HiveField(0)
  final String sinavTarihi;
  @HiveField(1)
  final String sonuc;
  @HiveField(2)
  final String yaziliNotuOrt;
  @HiveField(3)
  final String sozluNotuOrt;
  @HiveField(4)
  final String genelNotOrt;
  @HiveField(5)
  final String harfKodu;

  const YeterlilikBilgisiEntity({
    this.sinavTarihi = '',
    this.sonuc = '',
    this.yaziliNotuOrt = '',
    this.sozluNotuOrt = '',
    this.genelNotOrt = '',
    this.harfKodu = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Sınav Tarihi': sinavTarihi,
        'Sonuç': sonuc,
        'Yazılı Not Ort.': yaziliNotuOrt,
        'Sözlü Not Ort.': sozluNotuOrt,
        'Genel Not Ort.': genelNotOrt,
        'Harf Kodu': harfKodu,
      };
}

// ---------------------------------------------------------------------------
// 12. Proje Bilgileri
// ---------------------------------------------------------------------------

@HiveType(typeId: 22)
class ProjeBilgisiEntity {
  @HiveField(0)
  final String ogretimYili;
  @HiveField(1)
  final String donemi;
  @HiveField(2)
  final String konu;
  @HiveField(3)
  final String baslamaTarihi;
  @HiveField(4)
  final String bitirmeTarihi;
  @HiveField(5)
  final String aciklama;

  const ProjeBilgisiEntity({
    this.ogretimYili = '',
    this.donemi = '',
    this.konu = '',
    this.baslamaTarihi = '',
    this.bitirmeTarihi = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Konu': konu,
        'Başlama Tarihi': baslamaTarihi,
        'Bitirme Tarihi': bitirmeTarihi,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 13. Tez Bilgileri
// ---------------------------------------------------------------------------

@HiveType(typeId: 23)
class TezBilgisiEntity {
  @HiveField(0)
  final String tezKonusu;
  @HiveField(1)
  final String ogretimYili;
  @HiveField(2)
  final String donemi;
  @HiveField(3)
  final String tarih;
  @HiveField(4)
  final String aciklama;

  const TezBilgisiEntity({
    this.tezKonusu = '',
    this.ogretimYili = '',
    this.donemi = '',
    this.tarih = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Tez Konusu': tezKonusu,
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Tarih': tarih,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 14. Araştırma Raporları
// ---------------------------------------------------------------------------

@HiveType(typeId: 24)
class ArastirmaRaporuEntity {
  @HiveField(0)
  final String konusu;
  @HiveField(1)
  final String donemi;
  @HiveField(2)
  final String tarih;
  @HiveField(3)
  final String basariNotu;
  @HiveField(4)
  final String sonuc;

  const ArastirmaRaporuEntity({
    this.konusu = '',
    this.donemi = '',
    this.tarih = '',
    this.basariNotu = '',
    this.sonuc = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Konusu': konusu,
        'Dönemi': donemi,
        'Tarih': tarih,
        'Başarı Notu': basariNotu,
        'Sonuç': sonuc,
      };
}

// ---------------------------------------------------------------------------
// 15. Tez İzleme Sınavları
// ---------------------------------------------------------------------------

@HiveType(typeId: 25)
class TezIzlemeSinaviEntity {
  @HiveField(0)
  final String sinavTarihi;
  @HiveField(1)
  final String sonuc;
  @HiveField(2)
  final String ogretimYili;
  @HiveField(3)
  final String donemi;
  @HiveField(4)
  final String aciklama;

  const TezIzlemeSinaviEntity({
    this.sinavTarihi = '',
    this.sonuc = '',
    this.ogretimYili = '',
    this.donemi = '',
    this.aciklama = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Sınav Tarihi': sinavTarihi,
        'Sonuç': sonuc,
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Açıklama': aciklama,
      };
}

// ---------------------------------------------------------------------------
// 16. Tez Savunma Sınavları
// ---------------------------------------------------------------------------

@HiveType(typeId: 26)
class TezSavunmaSinaviEntity {
  @HiveField(0)
  final String sinavTarihi;
  @HiveField(1)
  final String ogretimYili;
  @HiveField(2)
  final String donemi;
  @HiveField(3)
  final String durumu;
  @HiveField(4)
  final String mezuniyetTarihi;
  @HiveField(5)
  final String tezinAdi;

  const TezSavunmaSinaviEntity({
    this.sinavTarihi = '',
    this.ogretimYili = '',
    this.donemi = '',
    this.durumu = '',
    this.mezuniyetTarihi = '',
    this.tezinAdi = '',
  });

  Map<String, dynamic> toDisplayMap() => {
        'Sınav Tarihi': sinavTarihi,
        'Öğretim Yılı': ogretimYili,
        'Dönemi': donemi,
        'Durumu': durumu,
        'Mezuniyet Tarihi': mezuniyetTarihi,
        'Tezin Adı': tezinAdi,
      };
}
