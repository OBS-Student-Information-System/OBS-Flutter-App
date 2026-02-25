// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_file_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StudentFileEntityAdapter extends TypeAdapter<StudentFileEntity> {
  @override
  final int typeId = 9;

  @override
  StudentFileEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StudentFileEntity(
      genelBilgiler: fields[0] as GenelBilgilerEntity,
      egitimBilgileri: (fields[1] as List).cast<EgitimBilgisiEntity>(),
      cezaBilgileri: (fields[2] as List).cast<CezaBilgisiEntity>(),
      hazirlikDurumu: (fields[3] as List).cast<HazirlikDurumuEntity>(),
      bursVeBelgeler: (fields[4] as List).cast<BursVeBelgeEntity>(),
      kulupToplulukEtk: (fields[5] as List).cast<KulupToplulukEtkEntity>(),
      digerBilgilerEtk: (fields[6] as List).cast<DigerBilgilerEtkEntity>(),
      kayitDondurma: (fields[7] as List).cast<KayitDondurmaEntity>(),
      onurYuksekOnur: (fields[8] as List).cast<OnurYuksekOnurEntity>(),
      yonetimKuruluKarar: (fields[9] as List).cast<YonetimKuruluKararEntity>(),
      seminerBilgileri: (fields[10] as List).cast<SeminerBilgisiEntity>(),
      yeterlilikBilgileri: (fields[11] as List).cast<YeterlilikBilgisiEntity>(),
      projeBilgileri: (fields[12] as List).cast<ProjeBilgisiEntity>(),
      tezBilgileri: (fields[13] as List).cast<TezBilgisiEntity>(),
      arastirmaRaporlari: (fields[14] as List).cast<ArastirmaRaporuEntity>(),
      tezIzlemeSinavlari: (fields[15] as List).cast<TezIzlemeSinaviEntity>(),
      tezSavunmaSinavlari: (fields[16] as List).cast<TezSavunmaSinaviEntity>(),
      fetchedAt: fields[17] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, StudentFileEntity obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.genelBilgiler)
      ..writeByte(1)
      ..write(obj.egitimBilgileri)
      ..writeByte(2)
      ..write(obj.cezaBilgileri)
      ..writeByte(3)
      ..write(obj.hazirlikDurumu)
      ..writeByte(4)
      ..write(obj.bursVeBelgeler)
      ..writeByte(5)
      ..write(obj.kulupToplulukEtk)
      ..writeByte(6)
      ..write(obj.digerBilgilerEtk)
      ..writeByte(7)
      ..write(obj.kayitDondurma)
      ..writeByte(8)
      ..write(obj.onurYuksekOnur)
      ..writeByte(9)
      ..write(obj.yonetimKuruluKarar)
      ..writeByte(10)
      ..write(obj.seminerBilgileri)
      ..writeByte(11)
      ..write(obj.yeterlilikBilgileri)
      ..writeByte(12)
      ..write(obj.projeBilgileri)
      ..writeByte(13)
      ..write(obj.tezBilgileri)
      ..writeByte(14)
      ..write(obj.arastirmaRaporlari)
      ..writeByte(15)
      ..write(obj.tezIzlemeSinavlari)
      ..writeByte(16)
      ..write(obj.tezSavunmaSinavlari)
      ..writeByte(17)
      ..write(obj.fetchedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StudentFileEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GenelBilgilerEntityAdapter extends TypeAdapter<GenelBilgilerEntity> {
  @override
  final int typeId = 10;

  @override
  GenelBilgilerEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GenelBilgilerEntity(
      programNormalAzamiSure: fields[0] as String,
      capKaydi: fields[1] as String,
      kayitTarihiOgrenciSinif: fields[2] as String,
      yanDalKaydi: fields[3] as String,
      okuduguYil: fields[4] as String,
      cezaDurumu: fields[5] as String,
      yeniKanunaGore: fields[6] as String,
      kayitDondurma: fields[7] as String,
      aktifDonemDersKayitSayisi: fields[8] as String,
      katkiOgrenimUcreti: fields[9] as String,
      tezSeminerSayisi: fields[10] as String,
      degisimProgramiKs: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, GenelBilgilerEntity obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.programNormalAzamiSure)
      ..writeByte(1)
      ..write(obj.capKaydi)
      ..writeByte(2)
      ..write(obj.kayitTarihiOgrenciSinif)
      ..writeByte(3)
      ..write(obj.yanDalKaydi)
      ..writeByte(4)
      ..write(obj.okuduguYil)
      ..writeByte(5)
      ..write(obj.cezaDurumu)
      ..writeByte(6)
      ..write(obj.yeniKanunaGore)
      ..writeByte(7)
      ..write(obj.kayitDondurma)
      ..writeByte(8)
      ..write(obj.aktifDonemDersKayitSayisi)
      ..writeByte(9)
      ..write(obj.katkiOgrenimUcreti)
      ..writeByte(10)
      ..write(obj.tezSeminerSayisi)
      ..writeByte(11)
      ..write(obj.degisimProgramiKs);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GenelBilgilerEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class EgitimBilgisiEntityAdapter extends TypeAdapter<EgitimBilgisiEntity> {
  @override
  final int typeId = 11;

  @override
  EgitimBilgisiEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return EgitimBilgisiEntity(
      seviye: fields[0] as String,
      egitimTipi: fields[1] as String,
      okulAdi: fields[2] as String,
      basTar: fields[3] as String,
      bitTar: fields[4] as String,
      derece: fields[5] as String,
      ort: fields[6] as String,
      aciklama: fields[7] as String,
      notSistemi: fields[8] as String,
      alani: fields[9] as String,
      diplomaNo: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, EgitimBilgisiEntity obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.seviye)
      ..writeByte(1)
      ..write(obj.egitimTipi)
      ..writeByte(2)
      ..write(obj.okulAdi)
      ..writeByte(3)
      ..write(obj.basTar)
      ..writeByte(4)
      ..write(obj.bitTar)
      ..writeByte(5)
      ..write(obj.derece)
      ..writeByte(6)
      ..write(obj.ort)
      ..writeByte(7)
      ..write(obj.aciklama)
      ..writeByte(8)
      ..write(obj.notSistemi)
      ..writeByte(9)
      ..write(obj.alani)
      ..writeByte(10)
      ..write(obj.diplomaNo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EgitimBilgisiEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CezaBilgisiEntityAdapter extends TypeAdapter<CezaBilgisiEntity> {
  @override
  final int typeId = 12;

  @override
  CezaBilgisiEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CezaBilgisiEntity(
      cezaNedeni: fields[0] as String,
      kararSayisi: fields[1] as String,
      kararTarihi: fields[2] as String,
      ogretimYili: fields[3] as String,
      donemi: fields[4] as String,
      verilenCeza: fields[5] as String,
      aciklama: fields[6] as String,
      affedilmeNedeni: fields[7] as String,
      affedilmeTarihi: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CezaBilgisiEntity obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.cezaNedeni)
      ..writeByte(1)
      ..write(obj.kararSayisi)
      ..writeByte(2)
      ..write(obj.kararTarihi)
      ..writeByte(3)
      ..write(obj.ogretimYili)
      ..writeByte(4)
      ..write(obj.donemi)
      ..writeByte(5)
      ..write(obj.verilenCeza)
      ..writeByte(6)
      ..write(obj.aciklama)
      ..writeByte(7)
      ..write(obj.affedilmeNedeni)
      ..writeByte(8)
      ..write(obj.affedilmeTarihi);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CezaBilgisiEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HazirlikDurumuEntityAdapter extends TypeAdapter<HazirlikDurumuEntity> {
  @override
  final int typeId = 13;

  @override
  HazirlikDurumuEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HazirlikDurumuEntity(
      ogretimYili: fields[0] as String,
      donemi: fields[1] as String,
      dil: fields[2] as String,
      sinavTarihi: fields[3] as String,
      not1: fields[4] as String,
      not2: fields[5] as String,
      durum: fields[6] as String,
      seviye: fields[7] as String,
      kur: fields[8] as String,
      harfKodu: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HazirlikDurumuEntity obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.ogretimYili)
      ..writeByte(1)
      ..write(obj.donemi)
      ..writeByte(2)
      ..write(obj.dil)
      ..writeByte(3)
      ..write(obj.sinavTarihi)
      ..writeByte(4)
      ..write(obj.not1)
      ..writeByte(5)
      ..write(obj.not2)
      ..writeByte(6)
      ..write(obj.durum)
      ..writeByte(7)
      ..write(obj.seviye)
      ..writeByte(8)
      ..write(obj.kur)
      ..writeByte(9)
      ..write(obj.harfKodu);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HazirlikDurumuEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BursVeBelgeEntityAdapter extends TypeAdapter<BursVeBelgeEntity> {
  @override
  final int typeId = 14;

  @override
  BursVeBelgeEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BursVeBelgeEntity(
      bursTuruBelgeTuru: fields[0] as String,
      bursuVerenBelgeTuru: fields[1] as String,
      baslangicTarihi: fields[2] as String,
      bitisTarihi: fields[3] as String,
      sureAy: fields[4] as String,
      miktar: fields[5] as String,
      aciklama: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BursVeBelgeEntity obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.bursTuruBelgeTuru)
      ..writeByte(1)
      ..write(obj.bursuVerenBelgeTuru)
      ..writeByte(2)
      ..write(obj.baslangicTarihi)
      ..writeByte(3)
      ..write(obj.bitisTarihi)
      ..writeByte(4)
      ..write(obj.sureAy)
      ..writeByte(5)
      ..write(obj.miktar)
      ..writeByte(6)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BursVeBelgeEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class KulupToplulukEtkEntityAdapter
    extends TypeAdapter<KulupToplulukEtkEntity> {
  @override
  final int typeId = 15;

  @override
  KulupToplulukEtkEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return KulupToplulukEtkEntity(
      kulupAdi: fields[0] as String,
      uyeTarihi: fields[1] as String,
      ayrilmaTarihi: fields[2] as String,
      gorev: fields[3] as String,
      aciklama: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, KulupToplulukEtkEntity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.kulupAdi)
      ..writeByte(1)
      ..write(obj.uyeTarihi)
      ..writeByte(2)
      ..write(obj.ayrilmaTarihi)
      ..writeByte(3)
      ..write(obj.gorev)
      ..writeByte(4)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KulupToplulukEtkEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DigerBilgilerEtkEntityAdapter
    extends TypeAdapter<DigerBilgilerEtkEntity> {
  @override
  final int typeId = 16;

  @override
  DigerBilgilerEtkEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DigerBilgilerEtkEntity(
      turu: fields[0] as String,
      bilgi: fields[1] as String,
      seviyesi: fields[2] as String,
      tarih: fields[3] as String,
      belge: fields[4] as String,
      belgeVerilisTarihi: fields[5] as String,
      kurum: fields[6] as String,
      aciklama: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DigerBilgilerEtkEntity obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.turu)
      ..writeByte(1)
      ..write(obj.bilgi)
      ..writeByte(2)
      ..write(obj.seviyesi)
      ..writeByte(3)
      ..write(obj.tarih)
      ..writeByte(4)
      ..write(obj.belge)
      ..writeByte(5)
      ..write(obj.belgeVerilisTarihi)
      ..writeByte(6)
      ..write(obj.kurum)
      ..writeByte(7)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DigerBilgilerEtkEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class KayitDondurmaEntityAdapter extends TypeAdapter<KayitDondurmaEntity> {
  @override
  final int typeId = 17;

  @override
  KayitDondurmaEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return KayitDondurmaEntity(
      nedeni: fields[0] as String,
      ogretimYili: fields[1] as String,
      donemi: fields[2] as String,
      sure: fields[3] as String,
      kararTarihi: fields[4] as String,
      kararSayisi: fields[5] as String,
      aciklama: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, KayitDondurmaEntity obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.nedeni)
      ..writeByte(1)
      ..write(obj.ogretimYili)
      ..writeByte(2)
      ..write(obj.donemi)
      ..writeByte(3)
      ..write(obj.sure)
      ..writeByte(4)
      ..write(obj.kararTarihi)
      ..writeByte(5)
      ..write(obj.kararSayisi)
      ..writeByte(6)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KayitDondurmaEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OnurYuksekOnurEntityAdapter extends TypeAdapter<OnurYuksekOnurEntity> {
  @override
  final int typeId = 18;

  @override
  OnurYuksekOnurEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnurYuksekOnurEntity(
      ogretimYili: fields[0] as String,
      donemi: fields[1] as String,
      onurDurumu: fields[2] as String,
      kararTarih: fields[3] as String,
      kararSayi: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, OnurYuksekOnurEntity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.ogretimYili)
      ..writeByte(1)
      ..write(obj.donemi)
      ..writeByte(2)
      ..write(obj.onurDurumu)
      ..writeByte(3)
      ..write(obj.kararTarih)
      ..writeByte(4)
      ..write(obj.kararSayi);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnurYuksekOnurEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class YonetimKuruluKararEntityAdapter
    extends TypeAdapter<YonetimKuruluKararEntity> {
  @override
  final int typeId = 19;

  @override
  YonetimKuruluKararEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return YonetimKuruluKararEntity(
      kararTarihi: fields[0] as String,
      kararSayisi: fields[1] as String,
      karariVerenKurum: fields[2] as String,
      turu: fields[3] as String,
      ilgiliMakamOrgAd: fields[4] as String,
      konusuVeOzeti: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, YonetimKuruluKararEntity obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.kararTarihi)
      ..writeByte(1)
      ..write(obj.kararSayisi)
      ..writeByte(2)
      ..write(obj.karariVerenKurum)
      ..writeByte(3)
      ..write(obj.turu)
      ..writeByte(4)
      ..write(obj.ilgiliMakamOrgAd)
      ..writeByte(5)
      ..write(obj.konusuVeOzeti);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is YonetimKuruluKararEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SeminerBilgisiEntityAdapter extends TypeAdapter<SeminerBilgisiEntity> {
  @override
  final int typeId = 20;

  @override
  SeminerBilgisiEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SeminerBilgisiEntity(
      seminerKonusu: fields[0] as String,
      tarih: fields[1] as String,
      ogretimYili: fields[2] as String,
      donem: fields[3] as String,
      durumu: fields[4] as String,
      aciklama: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SeminerBilgisiEntity obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.seminerKonusu)
      ..writeByte(1)
      ..write(obj.tarih)
      ..writeByte(2)
      ..write(obj.ogretimYili)
      ..writeByte(3)
      ..write(obj.donem)
      ..writeByte(4)
      ..write(obj.durumu)
      ..writeByte(5)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeminerBilgisiEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class YeterlilikBilgisiEntityAdapter
    extends TypeAdapter<YeterlilikBilgisiEntity> {
  @override
  final int typeId = 21;

  @override
  YeterlilikBilgisiEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return YeterlilikBilgisiEntity(
      sinavTarihi: fields[0] as String,
      sonuc: fields[1] as String,
      yaziliNotuOrt: fields[2] as String,
      sozluNotuOrt: fields[3] as String,
      genelNotOrt: fields[4] as String,
      harfKodu: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, YeterlilikBilgisiEntity obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.sinavTarihi)
      ..writeByte(1)
      ..write(obj.sonuc)
      ..writeByte(2)
      ..write(obj.yaziliNotuOrt)
      ..writeByte(3)
      ..write(obj.sozluNotuOrt)
      ..writeByte(4)
      ..write(obj.genelNotOrt)
      ..writeByte(5)
      ..write(obj.harfKodu);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is YeterlilikBilgisiEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProjeBilgisiEntityAdapter extends TypeAdapter<ProjeBilgisiEntity> {
  @override
  final int typeId = 22;

  @override
  ProjeBilgisiEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProjeBilgisiEntity(
      ogretimYili: fields[0] as String,
      donemi: fields[1] as String,
      konu: fields[2] as String,
      baslamaTarihi: fields[3] as String,
      bitirmeTarihi: fields[4] as String,
      aciklama: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ProjeBilgisiEntity obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.ogretimYili)
      ..writeByte(1)
      ..write(obj.donemi)
      ..writeByte(2)
      ..write(obj.konu)
      ..writeByte(3)
      ..write(obj.baslamaTarihi)
      ..writeByte(4)
      ..write(obj.bitirmeTarihi)
      ..writeByte(5)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProjeBilgisiEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TezBilgisiEntityAdapter extends TypeAdapter<TezBilgisiEntity> {
  @override
  final int typeId = 23;

  @override
  TezBilgisiEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TezBilgisiEntity(
      tezKonusu: fields[0] as String,
      ogretimYili: fields[1] as String,
      donemi: fields[2] as String,
      tarih: fields[3] as String,
      aciklama: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TezBilgisiEntity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.tezKonusu)
      ..writeByte(1)
      ..write(obj.ogretimYili)
      ..writeByte(2)
      ..write(obj.donemi)
      ..writeByte(3)
      ..write(obj.tarih)
      ..writeByte(4)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TezBilgisiEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ArastirmaRaporuEntityAdapter extends TypeAdapter<ArastirmaRaporuEntity> {
  @override
  final int typeId = 24;

  @override
  ArastirmaRaporuEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ArastirmaRaporuEntity(
      konusu: fields[0] as String,
      donemi: fields[1] as String,
      tarih: fields[2] as String,
      basariNotu: fields[3] as String,
      sonuc: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ArastirmaRaporuEntity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.konusu)
      ..writeByte(1)
      ..write(obj.donemi)
      ..writeByte(2)
      ..write(obj.tarih)
      ..writeByte(3)
      ..write(obj.basariNotu)
      ..writeByte(4)
      ..write(obj.sonuc);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ArastirmaRaporuEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TezIzlemeSinaviEntityAdapter extends TypeAdapter<TezIzlemeSinaviEntity> {
  @override
  final int typeId = 25;

  @override
  TezIzlemeSinaviEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TezIzlemeSinaviEntity(
      sinavTarihi: fields[0] as String,
      sonuc: fields[1] as String,
      ogretimYili: fields[2] as String,
      donemi: fields[3] as String,
      aciklama: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TezIzlemeSinaviEntity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.sinavTarihi)
      ..writeByte(1)
      ..write(obj.sonuc)
      ..writeByte(2)
      ..write(obj.ogretimYili)
      ..writeByte(3)
      ..write(obj.donemi)
      ..writeByte(4)
      ..write(obj.aciklama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TezIzlemeSinaviEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TezSavunmaSinaviEntityAdapter
    extends TypeAdapter<TezSavunmaSinaviEntity> {
  @override
  final int typeId = 26;

  @override
  TezSavunmaSinaviEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TezSavunmaSinaviEntity(
      sinavTarihi: fields[0] as String,
      ogretimYili: fields[1] as String,
      donemi: fields[2] as String,
      durumu: fields[3] as String,
      mezuniyetTarihi: fields[4] as String,
      tezinAdi: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TezSavunmaSinaviEntity obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.sinavTarihi)
      ..writeByte(1)
      ..write(obj.ogretimYili)
      ..writeByte(2)
      ..write(obj.donemi)
      ..writeByte(3)
      ..write(obj.durumu)
      ..writeByte(4)
      ..write(obj.mezuniyetTarihi)
      ..writeByte(5)
      ..write(obj.tezinAdi);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TezSavunmaSinaviEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
