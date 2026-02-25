import 'package:freezed_annotation/freezed_annotation.dart';
import '../entities/student_file_entity.dart';

part 'student_file_model.freezed.dart';
part 'student_file_model.g.dart';

@freezed
class StudentFileResponse with _$StudentFileResponse {
  const factory StudentFileResponse({
    @JsonKey(name: 'genel_bilgiler') required GenelBilgilerModel genelBilgiler,
    @JsonKey(name: 'egitim_bilgileri')
    required List<EgitimBilgisiModel> egitimBilgileri,
    @JsonKey(name: 'ceza_bilgileri')
    required List<CezaBilgisiModel> cezaBilgileri,
    @JsonKey(name: 'hazirlik_durumu')
    required List<HazirlikDurumuModel> hazirlikDurumu,
    @JsonKey(name: 'burs_ve_belgeler')
    required List<BursVeBelgeModel> bursVeBelgeler,
    @JsonKey(name: 'kulup_topluluk_etk')
    required List<KulupToplulukEtkModel> kulupToplulukEtk,
    @JsonKey(name: 'diger_bilgiler_etk')
    required List<DigerBilgilerEtkModel> digerBilgilerEtk,
    @JsonKey(name: 'kayit_dondurma')
    required List<KayitDondurmaModel> kayitDondurma,
    @JsonKey(name: 'onur_yuksek_onur')
    required List<OnurYuksekOnurModel> onurYuksekOnur,
    @JsonKey(name: 'yonetim_kurulu_karar')
    required List<YonetimKuruluKararModel> yonetimKuruluKarar,
    @JsonKey(name: 'seminer_bilgileri')
    required List<SeminerBilgisiModel> seminerBilgileri,
    @JsonKey(name: 'yeterlilik_bilgileri')
    required List<YeterlilikBilgisiModel> yeterlilikBilgileri,
    @JsonKey(name: 'proje_bilgileri')
    required List<ProjeBilgisiModel> projeBilgileri,
    @JsonKey(name: 'tez_bilgileri') required List<TezBilgisiModel> tezBilgileri,
    @JsonKey(name: 'arastirma_raporlari')
    required List<ArastirmaRaporuModel> arastirmaRaporlari,
    @JsonKey(name: 'tez_izleme_sinavlari')
    required List<TezIzlemeSinaviModel> tezIzlemeSinavlari,
    @JsonKey(name: 'tez_savunma_sinavlari')
    required List<TezSavunmaSinaviModel> tezSavunmaSinavlari,
    @JsonKey(name: 'fetched_at') String? fetchedAt,
  }) = _StudentFileResponse;

  factory StudentFileResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentFileResponseFromJson(json);
}

// ---------------------------------------------------------------------------
// 0. Genel Bilgiler
// ---------------------------------------------------------------------------
@freezed
class GenelBilgilerModel with _$GenelBilgilerModel {
  const factory GenelBilgilerModel({
    @JsonKey(name: 'program_normal_azami_sure')
    required String programNormalAzamiSure,
    @JsonKey(name: 'cap_kaydi') required String capKaydi,
    @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
    required String kayitTarihiOgrenciSinif,
    @JsonKey(name: 'yan_dal_kaydi') required String yanDalKaydi,
    @JsonKey(name: 'okudugu_yil') required String okuduguYil,
    @JsonKey(name: 'ceza_durumu') required String cezaDurumu,
    @JsonKey(name: 'yeni_kanuna_gore') required String yeniKanunaGore,
    @JsonKey(name: 'kayit_dondurma') required String kayitDondurma,
    @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
    required String aktifDonemDersKayitSayisi,
    @JsonKey(name: 'katki_ogrenim_ucreti') required String katkiOgrenimUcreti,
    @JsonKey(name: 'tez_seminer_sayisi') required String tezSeminerSayisi,
    @JsonKey(name: 'degisim_programi_ks') required String degisimProgramiKs,
  }) = _GenelBilgilerModel;

  factory GenelBilgilerModel.fromJson(Map<String, dynamic> json) =>
      _$GenelBilgilerModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 1. Eğitim Bilgileri
// ---------------------------------------------------------------------------
@freezed
class EgitimBilgisiModel with _$EgitimBilgisiModel {
  const factory EgitimBilgisiModel({
    // Actual column names from OBS HTML, normalized by _parse_grid():
    // Seviye, Eğitim Tipi, Okul Adı, Baş.Tar., Bit.Tar.,
    // Derece, Ort, Açıklama, Not Sistemi, Alanı, Diploma No
    @JsonKey(name: 'seviye') @Default('') String seviye,
    @JsonKey(name: 'egitim_tipi') @Default('') String egitimTipi,
    @JsonKey(name: 'okul_adi') @Default('') String okulAdi,
    @JsonKey(name: 'bas_tar') @Default('') String basTar,
    @JsonKey(name: 'bit_tar') @Default('') String bitTar,
    @JsonKey(name: 'derece') @Default('') String derece,
    @JsonKey(name: 'ort') @Default('') String ort,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
    @JsonKey(name: 'not_sistemi') @Default('') String notSistemi,
    @JsonKey(name: 'alani') @Default('') String alani,
    @JsonKey(name: 'diploma_no') @Default('') String diplomaNo,
  }) = _EgitimBilgisiModel;

  factory EgitimBilgisiModel.fromJson(Map<String, dynamic> json) =>
      _$EgitimBilgisiModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 2. Ceza Bilgileri
// ---------------------------------------------------------------------------
@freezed
class CezaBilgisiModel with _$CezaBilgisiModel {
  const factory CezaBilgisiModel({
    @JsonKey(name: 'ceza_nedeni') @Default('') String cezaNedeni,
    @JsonKey(name: 'karar_sayisi') @Default('') String kararSayisi,
    @JsonKey(name: 'karar_tarihi') @Default('') String kararTarihi,
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'verilen_ceza') @Default('') String verilenCeza,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
    @JsonKey(name: 'affedilme_nedeni') @Default('') String affedilmeNedeni,
    @JsonKey(name: 'affedilme_tarihi') @Default('') String affedilmeTarihi,
  }) = _CezaBilgisiModel;

  factory CezaBilgisiModel.fromJson(Map<String, dynamic> json) =>
      _$CezaBilgisiModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 3. Hazırlık Durumu
// ---------------------------------------------------------------------------
@freezed
class HazirlikDurumuModel with _$HazirlikDurumuModel {
  const factory HazirlikDurumuModel({
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'dil') @Default('') String dil,
    @JsonKey(name: 'sinav_tarihi') @Default('') String sinavTarihi,
    @JsonKey(name: 'not1') @Default('') String not1,
    @JsonKey(name: 'not2') @Default('') String not2,
    @JsonKey(name: 'durum') @Default('') String durum,
    @JsonKey(name: 'seviye') @Default('') String seviye,
    @JsonKey(name: 'kur') @Default('') String kur,
    @JsonKey(name: 'harf_kodu') @Default('') String harfKodu,
  }) = _HazirlikDurumuModel;

  factory HazirlikDurumuModel.fromJson(Map<String, dynamic> json) =>
      _$HazirlikDurumuModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 4. Burs ve Belgeler
// ---------------------------------------------------------------------------
@freezed
class BursVeBelgeModel with _$BursVeBelgeModel {
  const factory BursVeBelgeModel({
    @Default('')
    @JsonKey(name: 'burs_turu_belge_turu')
    String bursTuruBelgeTuru,
    @Default('')
    @JsonKey(name: 'bursu_veren_belge_turu')
    String bursuVerenBelgeTuru,
    @JsonKey(name: 'baslangic_tarihi') @Default('') String baslangicTarihi,
    @JsonKey(name: 'bitis_tarihi') @Default('') String bitisTarihi,
    @JsonKey(name: 'sure_ay') @Default('') String sureAy,
    @JsonKey(name: 'miktar') @Default('') String miktar,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _BursVeBelgeModel;

  factory BursVeBelgeModel.fromJson(Map<String, dynamic> json) =>
      _$BursVeBelgeModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 5. Kulüp/Topluluk Etkinlikleri
// ---------------------------------------------------------------------------
@freezed
class KulupToplulukEtkModel with _$KulupToplulukEtkModel {
  const factory KulupToplulukEtkModel({
    @JsonKey(name: 'kulup_adi') @Default('') String kulupAdi,
    @JsonKey(name: 'uye_tarihi') @Default('') String uyeTarihi,
    @JsonKey(name: 'ayrilma_tarihi') @Default('') String ayrilmaTarihi,
    @JsonKey(name: 'gorev') @Default('') String gorev,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _KulupToplulukEtkModel;

  factory KulupToplulukEtkModel.fromJson(Map<String, dynamic> json) =>
      _$KulupToplulukEtkModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 6. Diğer Bilgiler ve Etkinlikler
// ---------------------------------------------------------------------------
@freezed
class DigerBilgilerEtkModel with _$DigerBilgilerEtkModel {
  const factory DigerBilgilerEtkModel({
    @JsonKey(name: 'turu') @Default('') String turu,
    @JsonKey(name: 'bilgi') @Default('') String bilgi,
    @JsonKey(name: 'seviyesi') @Default('') String seviyesi,
    @JsonKey(name: 'tarih') @Default('') String tarih,
    @JsonKey(name: 'belge') @Default('') String belge,
    @Default('')
    @JsonKey(name: 'belge_verilis_tarihi')
    String belgeVerilisTarihi,
    @JsonKey(name: 'kurum') @Default('') String kurum,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _DigerBilgilerEtkModel;

  factory DigerBilgilerEtkModel.fromJson(Map<String, dynamic> json) =>
      _$DigerBilgilerEtkModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 7. Kayıt Dondurma
// ---------------------------------------------------------------------------
@freezed
class KayitDondurmaModel with _$KayitDondurmaModel {
  const factory KayitDondurmaModel({
    @JsonKey(name: 'nedeni') @Default('') String nedeni,
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'sure') @Default('') String sure,
    @JsonKey(name: 'karar_tarihi') @Default('') String kararTarihi,
    @JsonKey(name: 'karar_sayisi') @Default('') String kararSayisi,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _KayitDondurmaModel;

  factory KayitDondurmaModel.fromJson(Map<String, dynamic> json) =>
      _$KayitDondurmaModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 8. Onur / Yüksek Onur
// ---------------------------------------------------------------------------
@freezed
class OnurYuksekOnurModel with _$OnurYuksekOnurModel {
  const factory OnurYuksekOnurModel({
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'onur_durumu') @Default('') String onurDurumu,
    @JsonKey(name: 'karar_tarih') @Default('') String kararTarih,
    @JsonKey(name: 'karar_sayi') @Default('') String kararSayi,
  }) = _OnurYuksekOnurModel;

  factory OnurYuksekOnurModel.fromJson(Map<String, dynamic> json) =>
      _$OnurYuksekOnurModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 9. Yönetim Kurulu Kararları
// ---------------------------------------------------------------------------
@freezed
class YonetimKuruluKararModel with _$YonetimKuruluKararModel {
  const factory YonetimKuruluKararModel({
    @JsonKey(name: 'karar_tarihi') @Default('') String kararTarihi,
    @JsonKey(name: 'karar_sayisi') @Default('') String kararSayisi,
    @JsonKey(name: 'karari_veren_kurum') @Default('') String karariVerenKurum,
    @JsonKey(name: 'turu') @Default('') String turu,
    @JsonKey(name: 'ilgili_makam_org_ad') @Default('') String ilgiliMakamOrgAd,
    @JsonKey(name: 'konusu_ve_ozeti') @Default('') String konusuVeOzeti,
  }) = _YonetimKuruluKararModel;

  factory YonetimKuruluKararModel.fromJson(Map<String, dynamic> json) =>
      _$YonetimKuruluKararModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 10. Seminer Bilgileri
// ---------------------------------------------------------------------------
@freezed
class SeminerBilgisiModel with _$SeminerBilgisiModel {
  const factory SeminerBilgisiModel({
    @JsonKey(name: 'seminer_konusu') @Default('') String seminerKonusu,
    @JsonKey(name: 'tarih') @Default('') String tarih,
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donem') @Default('') String donem,
    @JsonKey(name: 'durumu') @Default('') String durumu,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _SeminerBilgisiModel;

  factory SeminerBilgisiModel.fromJson(Map<String, dynamic> json) =>
      _$SeminerBilgisiModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 11. Yeterlilik Bilgileri
// ---------------------------------------------------------------------------
@freezed
class YeterlilikBilgisiModel with _$YeterlilikBilgisiModel {
  const factory YeterlilikBilgisiModel({
    @JsonKey(name: 'sinav_tarihi') @Default('') String sinavTarihi,
    @JsonKey(name: 'sonuc') @Default('') String sonuc,
    @JsonKey(name: 'yazili_notu_ort') @Default('') String yaziliNotuOrt,
    @JsonKey(name: 'sozlu_notu_ort') @Default('') String sozluNotuOrt,
    @JsonKey(name: 'genel_not_ort') @Default('') String genelNotOrt,
    @JsonKey(name: 'harf_kodu') @Default('') String harfKodu,
  }) = _YeterlilikBilgisiModel;

  factory YeterlilikBilgisiModel.fromJson(Map<String, dynamic> json) =>
      _$YeterlilikBilgisiModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 12. Proje Bilgileri
// ---------------------------------------------------------------------------
@freezed
class ProjeBilgisiModel with _$ProjeBilgisiModel {
  const factory ProjeBilgisiModel({
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'konu') @Default('') String konu,
    @JsonKey(name: 'baslama_tarihi') @Default('') String baslamaTarihi,
    @JsonKey(name: 'bitirme_tarihi') @Default('') String bitirmeTarihi,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _ProjeBilgisiModel;

  factory ProjeBilgisiModel.fromJson(Map<String, dynamic> json) =>
      _$ProjeBilgisiModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 13. Tez Bilgileri
// ---------------------------------------------------------------------------
@freezed
class TezBilgisiModel with _$TezBilgisiModel {
  const factory TezBilgisiModel({
    @JsonKey(name: 'tez_konusu') @Default('') String tezKonusu,
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'tarih') @Default('') String tarih,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _TezBilgisiModel;

  factory TezBilgisiModel.fromJson(Map<String, dynamic> json) =>
      _$TezBilgisiModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 14. Araştırma / Raporları
// ---------------------------------------------------------------------------
@freezed
class ArastirmaRaporuModel with _$ArastirmaRaporuModel {
  const factory ArastirmaRaporuModel({
    @JsonKey(name: 'konusu') @Default('') String konusu,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'tarih') @Default('') String tarih,
    @JsonKey(name: 'basari_notu') @Default('') String basariNotu,
    @JsonKey(name: 'sonuc') @Default('') String sonuc,
  }) = _ArastirmaRaporuModel;

  factory ArastirmaRaporuModel.fromJson(Map<String, dynamic> json) =>
      _$ArastirmaRaporuModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 15. Tez İzleme Sınavları
// ---------------------------------------------------------------------------
@freezed
class TezIzlemeSinaviModel with _$TezIzlemeSinaviModel {
  const factory TezIzlemeSinaviModel({
    @JsonKey(name: 'sinav_tarihi') @Default('') String sinavTarihi,
    @JsonKey(name: 'sonuc') @Default('') String sonuc,
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'aciklama') @Default('') String aciklama,
  }) = _TezIzlemeSinaviModel;

  factory TezIzlemeSinaviModel.fromJson(Map<String, dynamic> json) =>
      _$TezIzlemeSinaviModelFromJson(json);
}

// ---------------------------------------------------------------------------
// 16. Tez Savunma Sınavları
// ---------------------------------------------------------------------------
@freezed
class TezSavunmaSinaviModel with _$TezSavunmaSinaviModel {
  const factory TezSavunmaSinaviModel({
    @JsonKey(name: 'sinav_tarihi') @Default('') String sinavTarihi,
    @JsonKey(name: 'ogretim_yili') @Default('') String ogretimYili,
    @JsonKey(name: 'donemi') @Default('') String donemi,
    @JsonKey(name: 'durumu') @Default('') String durumu,
    @JsonKey(name: 'mezuniyet_tarihi') @Default('') String mezuniyetTarihi,
    @JsonKey(name: 'tezin_adi') @Default('') String tezinAdi,
  }) = _TezSavunmaSinaviModel;

  factory TezSavunmaSinaviModel.fromJson(Map<String, dynamic> json) =>
      _$TezSavunmaSinaviModelFromJson(json);
}

// ===========================================================================
// DTO → Entity Mapper Extensions
// The Repository calls .toEntity() on every DTO before handing data to the
// Domain / UI layers. The UI must never import these DTOs directly.
// ===========================================================================

extension StudentFileResponseMapper on StudentFileResponse {
  StudentFileEntity toEntity() => StudentFileEntity(
        genelBilgiler: genelBilgiler.toEntity(),
        egitimBilgileri: egitimBilgileri.map((e) => e.toEntity()).toList(),
        cezaBilgileri: cezaBilgileri.map((e) => e.toEntity()).toList(),
        hazirlikDurumu: hazirlikDurumu.map((e) => e.toEntity()).toList(),
        bursVeBelgeler: bursVeBelgeler.map((e) => e.toEntity()).toList(),
        kulupToplulukEtk: kulupToplulukEtk.map((e) => e.toEntity()).toList(),
        digerBilgilerEtk: digerBilgilerEtk.map((e) => e.toEntity()).toList(),
        kayitDondurma: kayitDondurma.map((e) => e.toEntity()).toList(),
        onurYuksekOnur: onurYuksekOnur.map((e) => e.toEntity()).toList(),
        yonetimKuruluKarar:
            yonetimKuruluKarar.map((e) => e.toEntity()).toList(),
        seminerBilgileri: seminerBilgileri.map((e) => e.toEntity()).toList(),
        yeterlilikBilgileri:
            yeterlilikBilgileri.map((e) => e.toEntity()).toList(),
        projeBilgileri: projeBilgileri.map((e) => e.toEntity()).toList(),
        tezBilgileri: tezBilgileri.map((e) => e.toEntity()).toList(),
        arastirmaRaporlari:
            arastirmaRaporlari.map((e) => e.toEntity()).toList(),
        tezIzlemeSinavlari:
            tezIzlemeSinavlari.map((e) => e.toEntity()).toList(),
        tezSavunmaSinavlari:
            tezSavunmaSinavlari.map((e) => e.toEntity()).toList(),
        fetchedAt: fetchedAt != null ? DateTime.tryParse(fetchedAt!) : null,
      );
}

extension GenelBilgilerModelMapper on GenelBilgilerModel {
  GenelBilgilerEntity toEntity() => GenelBilgilerEntity(
        programNormalAzamiSure: programNormalAzamiSure,
        capKaydi: capKaydi,
        kayitTarihiOgrenciSinif: kayitTarihiOgrenciSinif,
        yanDalKaydi: yanDalKaydi,
        okuduguYil: okuduguYil,
        cezaDurumu: cezaDurumu,
        yeniKanunaGore: yeniKanunaGore,
        kayitDondurma: kayitDondurma,
        aktifDonemDersKayitSayisi: aktifDonemDersKayitSayisi,
        katkiOgrenimUcreti: katkiOgrenimUcreti,
        tezSeminerSayisi: tezSeminerSayisi,
        degisimProgramiKs: degisimProgramiKs,
      );
}

extension EgitimBilgisiModelMapper on EgitimBilgisiModel {
  EgitimBilgisiEntity toEntity() => EgitimBilgisiEntity(
        seviye: seviye,
        egitimTipi: egitimTipi,
        okulAdi: okulAdi,
        basTar: basTar,
        bitTar: bitTar,
        derece: derece,
        ort: ort,
        aciklama: aciklama,
        notSistemi: notSistemi,
        alani: alani,
        diplomaNo: diplomaNo,
      );
}

extension CezaBilgisiModelMapper on CezaBilgisiModel {
  CezaBilgisiEntity toEntity() => CezaBilgisiEntity(
        cezaNedeni: cezaNedeni,
        kararSayisi: kararSayisi,
        kararTarihi: kararTarihi,
        ogretimYili: ogretimYili,
        donemi: donemi,
        verilenCeza: verilenCeza,
        aciklama: aciklama,
        affedilmeNedeni: affedilmeNedeni,
        affedilmeTarihi: affedilmeTarihi,
      );
}

extension HazirlikDurumuModelMapper on HazirlikDurumuModel {
  HazirlikDurumuEntity toEntity() => HazirlikDurumuEntity(
        ogretimYili: ogretimYili,
        donemi: donemi,
        dil: dil,
        sinavTarihi: sinavTarihi,
        not1: not1,
        not2: not2,
        durum: durum,
        seviye: seviye,
        kur: kur,
        harfKodu: harfKodu,
      );
}

extension BursVeBelgeModelMapper on BursVeBelgeModel {
  BursVeBelgeEntity toEntity() => BursVeBelgeEntity(
        bursTuruBelgeTuru: bursTuruBelgeTuru,
        bursuVerenBelgeTuru: bursuVerenBelgeTuru,
        baslangicTarihi: baslangicTarihi,
        bitisTarihi: bitisTarihi,
        sureAy: sureAy,
        miktar: miktar,
        aciklama: aciklama,
      );
}

extension KulupToplulukEtkModelMapper on KulupToplulukEtkModel {
  KulupToplulukEtkEntity toEntity() => KulupToplulukEtkEntity(
        kulupAdi: kulupAdi,
        uyeTarihi: uyeTarihi,
        ayrilmaTarihi: ayrilmaTarihi,
        gorev: gorev,
        aciklama: aciklama,
      );
}

extension DigerBilgilerEtkModelMapper on DigerBilgilerEtkModel {
  DigerBilgilerEtkEntity toEntity() => DigerBilgilerEtkEntity(
        turu: turu,
        bilgi: bilgi,
        seviyesi: seviyesi,
        tarih: tarih,
        belge: belge,
        belgeVerilisTarihi: belgeVerilisTarihi,
        kurum: kurum,
        aciklama: aciklama,
      );
}

extension KayitDondurmaModelMapper on KayitDondurmaModel {
  KayitDondurmaEntity toEntity() => KayitDondurmaEntity(
        nedeni: nedeni,
        ogretimYili: ogretimYili,
        donemi: donemi,
        sure: sure,
        kararTarihi: kararTarihi,
        kararSayisi: kararSayisi,
        aciklama: aciklama,
      );
}

extension OnurYuksekOnurModelMapper on OnurYuksekOnurModel {
  OnurYuksekOnurEntity toEntity() => OnurYuksekOnurEntity(
        ogretimYili: ogretimYili,
        donemi: donemi,
        onurDurumu: onurDurumu,
        kararTarih: kararTarih,
        kararSayi: kararSayi,
      );
}

extension YonetimKuruluKararModelMapper on YonetimKuruluKararModel {
  YonetimKuruluKararEntity toEntity() => YonetimKuruluKararEntity(
        kararTarihi: kararTarihi,
        kararSayisi: kararSayisi,
        karariVerenKurum: karariVerenKurum,
        turu: turu,
        ilgiliMakamOrgAd: ilgiliMakamOrgAd,
        konusuVeOzeti: konusuVeOzeti,
      );
}

extension SeminerBilgisiModelMapper on SeminerBilgisiModel {
  SeminerBilgisiEntity toEntity() => SeminerBilgisiEntity(
        seminerKonusu: seminerKonusu,
        tarih: tarih,
        ogretimYili: ogretimYili,
        donem: donem,
        durumu: durumu,
        aciklama: aciklama,
      );
}

extension YeterlilikBilgisiModelMapper on YeterlilikBilgisiModel {
  YeterlilikBilgisiEntity toEntity() => YeterlilikBilgisiEntity(
        sinavTarihi: sinavTarihi,
        sonuc: sonuc,
        yaziliNotuOrt: yaziliNotuOrt,
        sozluNotuOrt: sozluNotuOrt,
        genelNotOrt: genelNotOrt,
        harfKodu: harfKodu,
      );
}

extension ProjeBilgisiModelMapper on ProjeBilgisiModel {
  ProjeBilgisiEntity toEntity() => ProjeBilgisiEntity(
        ogretimYili: ogretimYili,
        donemi: donemi,
        konu: konu,
        baslamaTarihi: baslamaTarihi,
        bitirmeTarihi: bitirmeTarihi,
        aciklama: aciklama,
      );
}

extension TezBilgisiModelMapper on TezBilgisiModel {
  TezBilgisiEntity toEntity() => TezBilgisiEntity(
        tezKonusu: tezKonusu,
        ogretimYili: ogretimYili,
        donemi: donemi,
        tarih: tarih,
        aciklama: aciklama,
      );
}

extension ArastirmaRaporuModelMapper on ArastirmaRaporuModel {
  ArastirmaRaporuEntity toEntity() => ArastirmaRaporuEntity(
        konusu: konusu,
        donemi: donemi,
        tarih: tarih,
        basariNotu: basariNotu,
        sonuc: sonuc,
      );
}

extension TezIzlemeSinaviModelMapper on TezIzlemeSinaviModel {
  TezIzlemeSinaviEntity toEntity() => TezIzlemeSinaviEntity(
        sinavTarihi: sinavTarihi,
        sonuc: sonuc,
        ogretimYili: ogretimYili,
        donemi: donemi,
        aciklama: aciklama,
      );
}

extension TezSavunmaSinaviModelMapper on TezSavunmaSinaviModel {
  TezSavunmaSinaviEntity toEntity() => TezSavunmaSinaviEntity(
        sinavTarihi: sinavTarihi,
        ogretimYili: ogretimYili,
        donemi: donemi,
        durumu: durumu,
        mezuniyetTarihi: mezuniyetTarihi,
        tezinAdi: tezinAdi,
      );
}
