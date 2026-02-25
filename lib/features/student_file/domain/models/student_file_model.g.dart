// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentFileResponseImpl _$$StudentFileResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$StudentFileResponseImpl(
      genelBilgiler: GenelBilgilerModel.fromJson(
          json['genel_bilgiler'] as Map<String, dynamic>),
      egitimBilgileri: (json['egitim_bilgileri'] as List<dynamic>)
          .map((e) => EgitimBilgisiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      cezaBilgileri: (json['ceza_bilgileri'] as List<dynamic>)
          .map((e) => CezaBilgisiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      hazirlikDurumu: (json['hazirlik_durumu'] as List<dynamic>)
          .map((e) => HazirlikDurumuModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      bursVeBelgeler: (json['burs_ve_belgeler'] as List<dynamic>)
          .map((e) => BursVeBelgeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      kulupToplulukEtk: (json['kulup_topluluk_etk'] as List<dynamic>)
          .map((e) => KulupToplulukEtkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      digerBilgilerEtk: (json['diger_bilgiler_etk'] as List<dynamic>)
          .map((e) => DigerBilgilerEtkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      kayitDondurma: (json['kayit_dondurma'] as List<dynamic>)
          .map((e) => KayitDondurmaModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      onurYuksekOnur: (json['onur_yuksek_onur'] as List<dynamic>)
          .map((e) => OnurYuksekOnurModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      yonetimKuruluKarar: (json['yonetim_kurulu_karar'] as List<dynamic>)
          .map((e) =>
              YonetimKuruluKararModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      seminerBilgileri: (json['seminer_bilgileri'] as List<dynamic>)
          .map((e) => SeminerBilgisiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      yeterlilikBilgileri: (json['yeterlilik_bilgileri'] as List<dynamic>)
          .map(
              (e) => YeterlilikBilgisiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      projeBilgileri: (json['proje_bilgileri'] as List<dynamic>)
          .map((e) => ProjeBilgisiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      tezBilgileri: (json['tez_bilgileri'] as List<dynamic>)
          .map((e) => TezBilgisiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      arastirmaRaporlari: (json['arastirma_raporlari'] as List<dynamic>)
          .map((e) => ArastirmaRaporuModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      tezIzlemeSinavlari: (json['tez_izleme_sinavlari'] as List<dynamic>)
          .map((e) => TezIzlemeSinaviModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      tezSavunmaSinavlari: (json['tez_savunma_sinavlari'] as List<dynamic>)
          .map((e) => TezSavunmaSinaviModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      fetchedAt: json['fetched_at'] as String?,
    );

Map<String, dynamic> _$$StudentFileResponseImplToJson(
        _$StudentFileResponseImpl instance) =>
    <String, dynamic>{
      'genel_bilgiler': instance.genelBilgiler,
      'egitim_bilgileri': instance.egitimBilgileri,
      'ceza_bilgileri': instance.cezaBilgileri,
      'hazirlik_durumu': instance.hazirlikDurumu,
      'burs_ve_belgeler': instance.bursVeBelgeler,
      'kulup_topluluk_etk': instance.kulupToplulukEtk,
      'diger_bilgiler_etk': instance.digerBilgilerEtk,
      'kayit_dondurma': instance.kayitDondurma,
      'onur_yuksek_onur': instance.onurYuksekOnur,
      'yonetim_kurulu_karar': instance.yonetimKuruluKarar,
      'seminer_bilgileri': instance.seminerBilgileri,
      'yeterlilik_bilgileri': instance.yeterlilikBilgileri,
      'proje_bilgileri': instance.projeBilgileri,
      'tez_bilgileri': instance.tezBilgileri,
      'arastirma_raporlari': instance.arastirmaRaporlari,
      'tez_izleme_sinavlari': instance.tezIzlemeSinavlari,
      'tez_savunma_sinavlari': instance.tezSavunmaSinavlari,
      'fetched_at': instance.fetchedAt,
    };

_$GenelBilgilerModelImpl _$$GenelBilgilerModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GenelBilgilerModelImpl(
      programNormalAzamiSure: json['program_normal_azami_sure'] as String,
      capKaydi: json['cap_kaydi'] as String,
      kayitTarihiOgrenciSinif: json['kayit_tarihi_ogrenci_sinif'] as String,
      yanDalKaydi: json['yan_dal_kaydi'] as String,
      okuduguYil: json['okudugu_yil'] as String,
      cezaDurumu: json['ceza_durumu'] as String,
      yeniKanunaGore: json['yeni_kanuna_gore'] as String,
      kayitDondurma: json['kayit_dondurma'] as String,
      aktifDonemDersKayitSayisi:
          json['aktif_donem_ders_kayit_sayisi'] as String,
      katkiOgrenimUcreti: json['katki_ogrenim_ucreti'] as String,
      tezSeminerSayisi: json['tez_seminer_sayisi'] as String,
      degisimProgramiKs: json['degisim_programi_ks'] as String,
    );

Map<String, dynamic> _$$GenelBilgilerModelImplToJson(
        _$GenelBilgilerModelImpl instance) =>
    <String, dynamic>{
      'program_normal_azami_sure': instance.programNormalAzamiSure,
      'cap_kaydi': instance.capKaydi,
      'kayit_tarihi_ogrenci_sinif': instance.kayitTarihiOgrenciSinif,
      'yan_dal_kaydi': instance.yanDalKaydi,
      'okudugu_yil': instance.okuduguYil,
      'ceza_durumu': instance.cezaDurumu,
      'yeni_kanuna_gore': instance.yeniKanunaGore,
      'kayit_dondurma': instance.kayitDondurma,
      'aktif_donem_ders_kayit_sayisi': instance.aktifDonemDersKayitSayisi,
      'katki_ogrenim_ucreti': instance.katkiOgrenimUcreti,
      'tez_seminer_sayisi': instance.tezSeminerSayisi,
      'degisim_programi_ks': instance.degisimProgramiKs,
    };

_$EgitimBilgisiModelImpl _$$EgitimBilgisiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$EgitimBilgisiModelImpl(
      seviye: json['seviye'] as String? ?? '',
      egitimTipi: json['egitim_tipi'] as String? ?? '',
      okulAdi: json['okul_adi'] as String? ?? '',
      basTar: json['bas_tar'] as String? ?? '',
      bitTar: json['bit_tar'] as String? ?? '',
      derece: json['derece'] as String? ?? '',
      ort: json['ort'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
      notSistemi: json['not_sistemi'] as String? ?? '',
      alani: json['alani'] as String? ?? '',
      diplomaNo: json['diploma_no'] as String? ?? '',
    );

Map<String, dynamic> _$$EgitimBilgisiModelImplToJson(
        _$EgitimBilgisiModelImpl instance) =>
    <String, dynamic>{
      'seviye': instance.seviye,
      'egitim_tipi': instance.egitimTipi,
      'okul_adi': instance.okulAdi,
      'bas_tar': instance.basTar,
      'bit_tar': instance.bitTar,
      'derece': instance.derece,
      'ort': instance.ort,
      'aciklama': instance.aciklama,
      'not_sistemi': instance.notSistemi,
      'alani': instance.alani,
      'diploma_no': instance.diplomaNo,
    };

_$CezaBilgisiModelImpl _$$CezaBilgisiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CezaBilgisiModelImpl(
      cezaNedeni: json['ceza_nedeni'] as String? ?? '',
      kararSayisi: json['karar_sayisi'] as String? ?? '',
      kararTarihi: json['karar_tarihi'] as String? ?? '',
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      verilenCeza: json['verilen_ceza'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
      affedilmeNedeni: json['affedilme_nedeni'] as String? ?? '',
      affedilmeTarihi: json['affedilme_tarihi'] as String? ?? '',
    );

Map<String, dynamic> _$$CezaBilgisiModelImplToJson(
        _$CezaBilgisiModelImpl instance) =>
    <String, dynamic>{
      'ceza_nedeni': instance.cezaNedeni,
      'karar_sayisi': instance.kararSayisi,
      'karar_tarihi': instance.kararTarihi,
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'verilen_ceza': instance.verilenCeza,
      'aciklama': instance.aciklama,
      'affedilme_nedeni': instance.affedilmeNedeni,
      'affedilme_tarihi': instance.affedilmeTarihi,
    };

_$HazirlikDurumuModelImpl _$$HazirlikDurumuModelImplFromJson(
        Map<String, dynamic> json) =>
    _$HazirlikDurumuModelImpl(
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      dil: json['dil'] as String? ?? '',
      sinavTarihi: json['sinav_tarihi'] as String? ?? '',
      not1: json['not1'] as String? ?? '',
      not2: json['not2'] as String? ?? '',
      durum: json['durum'] as String? ?? '',
      seviye: json['seviye'] as String? ?? '',
      kur: json['kur'] as String? ?? '',
      harfKodu: json['harf_kodu'] as String? ?? '',
    );

Map<String, dynamic> _$$HazirlikDurumuModelImplToJson(
        _$HazirlikDurumuModelImpl instance) =>
    <String, dynamic>{
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'dil': instance.dil,
      'sinav_tarihi': instance.sinavTarihi,
      'not1': instance.not1,
      'not2': instance.not2,
      'durum': instance.durum,
      'seviye': instance.seviye,
      'kur': instance.kur,
      'harf_kodu': instance.harfKodu,
    };

_$BursVeBelgeModelImpl _$$BursVeBelgeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BursVeBelgeModelImpl(
      bursTuruBelgeTuru: json['burs_turu_belge_turu'] as String? ?? '',
      bursuVerenBelgeTuru: json['bursu_veren_belge_turu'] as String? ?? '',
      baslangicTarihi: json['baslangic_tarihi'] as String? ?? '',
      bitisTarihi: json['bitis_tarihi'] as String? ?? '',
      sureAy: json['sure_ay'] as String? ?? '',
      miktar: json['miktar'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$BursVeBelgeModelImplToJson(
        _$BursVeBelgeModelImpl instance) =>
    <String, dynamic>{
      'burs_turu_belge_turu': instance.bursTuruBelgeTuru,
      'bursu_veren_belge_turu': instance.bursuVerenBelgeTuru,
      'baslangic_tarihi': instance.baslangicTarihi,
      'bitis_tarihi': instance.bitisTarihi,
      'sure_ay': instance.sureAy,
      'miktar': instance.miktar,
      'aciklama': instance.aciklama,
    };

_$KulupToplulukEtkModelImpl _$$KulupToplulukEtkModelImplFromJson(
        Map<String, dynamic> json) =>
    _$KulupToplulukEtkModelImpl(
      kulupAdi: json['kulup_adi'] as String? ?? '',
      uyeTarihi: json['uye_tarihi'] as String? ?? '',
      ayrilmaTarihi: json['ayrilma_tarihi'] as String? ?? '',
      gorev: json['gorev'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$KulupToplulukEtkModelImplToJson(
        _$KulupToplulukEtkModelImpl instance) =>
    <String, dynamic>{
      'kulup_adi': instance.kulupAdi,
      'uye_tarihi': instance.uyeTarihi,
      'ayrilma_tarihi': instance.ayrilmaTarihi,
      'gorev': instance.gorev,
      'aciklama': instance.aciklama,
    };

_$DigerBilgilerEtkModelImpl _$$DigerBilgilerEtkModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DigerBilgilerEtkModelImpl(
      turu: json['turu'] as String? ?? '',
      bilgi: json['bilgi'] as String? ?? '',
      seviyesi: json['seviyesi'] as String? ?? '',
      tarih: json['tarih'] as String? ?? '',
      belge: json['belge'] as String? ?? '',
      belgeVerilisTarihi: json['belge_verilis_tarihi'] as String? ?? '',
      kurum: json['kurum'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$DigerBilgilerEtkModelImplToJson(
        _$DigerBilgilerEtkModelImpl instance) =>
    <String, dynamic>{
      'turu': instance.turu,
      'bilgi': instance.bilgi,
      'seviyesi': instance.seviyesi,
      'tarih': instance.tarih,
      'belge': instance.belge,
      'belge_verilis_tarihi': instance.belgeVerilisTarihi,
      'kurum': instance.kurum,
      'aciklama': instance.aciklama,
    };

_$KayitDondurmaModelImpl _$$KayitDondurmaModelImplFromJson(
        Map<String, dynamic> json) =>
    _$KayitDondurmaModelImpl(
      nedeni: json['nedeni'] as String? ?? '',
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      sure: json['sure'] as String? ?? '',
      kararTarihi: json['karar_tarihi'] as String? ?? '',
      kararSayisi: json['karar_sayisi'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$KayitDondurmaModelImplToJson(
        _$KayitDondurmaModelImpl instance) =>
    <String, dynamic>{
      'nedeni': instance.nedeni,
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'sure': instance.sure,
      'karar_tarihi': instance.kararTarihi,
      'karar_sayisi': instance.kararSayisi,
      'aciklama': instance.aciklama,
    };

_$OnurYuksekOnurModelImpl _$$OnurYuksekOnurModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OnurYuksekOnurModelImpl(
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      onurDurumu: json['onur_durumu'] as String? ?? '',
      kararTarih: json['karar_tarih'] as String? ?? '',
      kararSayi: json['karar_sayi'] as String? ?? '',
    );

Map<String, dynamic> _$$OnurYuksekOnurModelImplToJson(
        _$OnurYuksekOnurModelImpl instance) =>
    <String, dynamic>{
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'onur_durumu': instance.onurDurumu,
      'karar_tarih': instance.kararTarih,
      'karar_sayi': instance.kararSayi,
    };

_$YonetimKuruluKararModelImpl _$$YonetimKuruluKararModelImplFromJson(
        Map<String, dynamic> json) =>
    _$YonetimKuruluKararModelImpl(
      kararTarihi: json['karar_tarihi'] as String? ?? '',
      kararSayisi: json['karar_sayisi'] as String? ?? '',
      karariVerenKurum: json['karari_veren_kurum'] as String? ?? '',
      turu: json['turu'] as String? ?? '',
      ilgiliMakamOrgAd: json['ilgili_makam_org_ad'] as String? ?? '',
      konusuVeOzeti: json['konusu_ve_ozeti'] as String? ?? '',
    );

Map<String, dynamic> _$$YonetimKuruluKararModelImplToJson(
        _$YonetimKuruluKararModelImpl instance) =>
    <String, dynamic>{
      'karar_tarihi': instance.kararTarihi,
      'karar_sayisi': instance.kararSayisi,
      'karari_veren_kurum': instance.karariVerenKurum,
      'turu': instance.turu,
      'ilgili_makam_org_ad': instance.ilgiliMakamOrgAd,
      'konusu_ve_ozeti': instance.konusuVeOzeti,
    };

_$SeminerBilgisiModelImpl _$$SeminerBilgisiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SeminerBilgisiModelImpl(
      seminerKonusu: json['seminer_konusu'] as String? ?? '',
      tarih: json['tarih'] as String? ?? '',
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donem: json['donem'] as String? ?? '',
      durumu: json['durumu'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$SeminerBilgisiModelImplToJson(
        _$SeminerBilgisiModelImpl instance) =>
    <String, dynamic>{
      'seminer_konusu': instance.seminerKonusu,
      'tarih': instance.tarih,
      'ogretim_yili': instance.ogretimYili,
      'donem': instance.donem,
      'durumu': instance.durumu,
      'aciklama': instance.aciklama,
    };

_$YeterlilikBilgisiModelImpl _$$YeterlilikBilgisiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$YeterlilikBilgisiModelImpl(
      sinavTarihi: json['sinav_tarihi'] as String? ?? '',
      sonuc: json['sonuc'] as String? ?? '',
      yaziliNotuOrt: json['yazili_notu_ort'] as String? ?? '',
      sozluNotuOrt: json['sozlu_notu_ort'] as String? ?? '',
      genelNotOrt: json['genel_not_ort'] as String? ?? '',
      harfKodu: json['harf_kodu'] as String? ?? '',
    );

Map<String, dynamic> _$$YeterlilikBilgisiModelImplToJson(
        _$YeterlilikBilgisiModelImpl instance) =>
    <String, dynamic>{
      'sinav_tarihi': instance.sinavTarihi,
      'sonuc': instance.sonuc,
      'yazili_notu_ort': instance.yaziliNotuOrt,
      'sozlu_notu_ort': instance.sozluNotuOrt,
      'genel_not_ort': instance.genelNotOrt,
      'harf_kodu': instance.harfKodu,
    };

_$ProjeBilgisiModelImpl _$$ProjeBilgisiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProjeBilgisiModelImpl(
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      konu: json['konu'] as String? ?? '',
      baslamaTarihi: json['baslama_tarihi'] as String? ?? '',
      bitirmeTarihi: json['bitirme_tarihi'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$ProjeBilgisiModelImplToJson(
        _$ProjeBilgisiModelImpl instance) =>
    <String, dynamic>{
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'konu': instance.konu,
      'baslama_tarihi': instance.baslamaTarihi,
      'bitirme_tarihi': instance.bitirmeTarihi,
      'aciklama': instance.aciklama,
    };

_$TezBilgisiModelImpl _$$TezBilgisiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TezBilgisiModelImpl(
      tezKonusu: json['tez_konusu'] as String? ?? '',
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      tarih: json['tarih'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$TezBilgisiModelImplToJson(
        _$TezBilgisiModelImpl instance) =>
    <String, dynamic>{
      'tez_konusu': instance.tezKonusu,
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'tarih': instance.tarih,
      'aciklama': instance.aciklama,
    };

_$ArastirmaRaporuModelImpl _$$ArastirmaRaporuModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ArastirmaRaporuModelImpl(
      konusu: json['konusu'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      tarih: json['tarih'] as String? ?? '',
      basariNotu: json['basari_notu'] as String? ?? '',
      sonuc: json['sonuc'] as String? ?? '',
    );

Map<String, dynamic> _$$ArastirmaRaporuModelImplToJson(
        _$ArastirmaRaporuModelImpl instance) =>
    <String, dynamic>{
      'konusu': instance.konusu,
      'donemi': instance.donemi,
      'tarih': instance.tarih,
      'basari_notu': instance.basariNotu,
      'sonuc': instance.sonuc,
    };

_$TezIzlemeSinaviModelImpl _$$TezIzlemeSinaviModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TezIzlemeSinaviModelImpl(
      sinavTarihi: json['sinav_tarihi'] as String? ?? '',
      sonuc: json['sonuc'] as String? ?? '',
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      aciklama: json['aciklama'] as String? ?? '',
    );

Map<String, dynamic> _$$TezIzlemeSinaviModelImplToJson(
        _$TezIzlemeSinaviModelImpl instance) =>
    <String, dynamic>{
      'sinav_tarihi': instance.sinavTarihi,
      'sonuc': instance.sonuc,
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'aciklama': instance.aciklama,
    };

_$TezSavunmaSinaviModelImpl _$$TezSavunmaSinaviModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TezSavunmaSinaviModelImpl(
      sinavTarihi: json['sinav_tarihi'] as String? ?? '',
      ogretimYili: json['ogretim_yili'] as String? ?? '',
      donemi: json['donemi'] as String? ?? '',
      durumu: json['durumu'] as String? ?? '',
      mezuniyetTarihi: json['mezuniyet_tarihi'] as String? ?? '',
      tezinAdi: json['tezin_adi'] as String? ?? '',
    );

Map<String, dynamic> _$$TezSavunmaSinaviModelImplToJson(
        _$TezSavunmaSinaviModelImpl instance) =>
    <String, dynamic>{
      'sinav_tarihi': instance.sinavTarihi,
      'ogretim_yili': instance.ogretimYili,
      'donemi': instance.donemi,
      'durumu': instance.durumu,
      'mezuniyet_tarihi': instance.mezuniyetTarihi,
      'tezin_adi': instance.tezinAdi,
    };
