// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_file_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StudentFileResponse _$StudentFileResponseFromJson(Map<String, dynamic> json) {
  return _StudentFileResponse.fromJson(json);
}

/// @nodoc
mixin _$StudentFileResponse {
  @JsonKey(name: 'genel_bilgiler')
  GenelBilgilerModel get genelBilgiler => throw _privateConstructorUsedError;
  @JsonKey(name: 'egitim_bilgileri')
  List<EgitimBilgisiModel> get egitimBilgileri =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'ceza_bilgileri')
  List<CezaBilgisiModel> get cezaBilgileri =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'hazirlik_durumu')
  List<HazirlikDurumuModel> get hazirlikDurumu =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'burs_ve_belgeler')
  List<BursVeBelgeModel> get bursVeBelgeler =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'kulup_topluluk_etk')
  List<KulupToplulukEtkModel> get kulupToplulukEtk =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'diger_bilgiler_etk')
  List<DigerBilgilerEtkModel> get digerBilgilerEtk =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'kayit_dondurma')
  List<KayitDondurmaModel> get kayitDondurma =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'onur_yuksek_onur')
  List<OnurYuksekOnurModel> get onurYuksekOnur =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'yonetim_kurulu_karar')
  List<YonetimKuruluKararModel> get yonetimKuruluKarar =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'seminer_bilgileri')
  List<SeminerBilgisiModel> get seminerBilgileri =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'yeterlilik_bilgileri')
  List<YeterlilikBilgisiModel> get yeterlilikBilgileri =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'proje_bilgileri')
  List<ProjeBilgisiModel> get projeBilgileri =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'tez_bilgileri')
  List<TezBilgisiModel> get tezBilgileri => throw _privateConstructorUsedError;
  @JsonKey(name: 'arastirma_raporlari')
  List<ArastirmaRaporuModel> get arastirmaRaporlari =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'tez_izleme_sinavlari')
  List<TezIzlemeSinaviModel> get tezIzlemeSinavlari =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'tez_savunma_sinavlari')
  List<TezSavunmaSinaviModel> get tezSavunmaSinavlari =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'fetched_at')
  String? get fetchedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StudentFileResponseCopyWith<StudentFileResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentFileResponseCopyWith<$Res> {
  factory $StudentFileResponseCopyWith(
          StudentFileResponse value, $Res Function(StudentFileResponse) then) =
      _$StudentFileResponseCopyWithImpl<$Res, StudentFileResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'genel_bilgiler') GenelBilgilerModel genelBilgiler,
      @JsonKey(name: 'egitim_bilgileri')
      List<EgitimBilgisiModel> egitimBilgileri,
      @JsonKey(name: 'ceza_bilgileri') List<CezaBilgisiModel> cezaBilgileri,
      @JsonKey(name: 'hazirlik_durumu')
      List<HazirlikDurumuModel> hazirlikDurumu,
      @JsonKey(name: 'burs_ve_belgeler') List<BursVeBelgeModel> bursVeBelgeler,
      @JsonKey(name: 'kulup_topluluk_etk')
      List<KulupToplulukEtkModel> kulupToplulukEtk,
      @JsonKey(name: 'diger_bilgiler_etk')
      List<DigerBilgilerEtkModel> digerBilgilerEtk,
      @JsonKey(name: 'kayit_dondurma') List<KayitDondurmaModel> kayitDondurma,
      @JsonKey(name: 'onur_yuksek_onur')
      List<OnurYuksekOnurModel> onurYuksekOnur,
      @JsonKey(name: 'yonetim_kurulu_karar')
      List<YonetimKuruluKararModel> yonetimKuruluKarar,
      @JsonKey(name: 'seminer_bilgileri')
      List<SeminerBilgisiModel> seminerBilgileri,
      @JsonKey(name: 'yeterlilik_bilgileri')
      List<YeterlilikBilgisiModel> yeterlilikBilgileri,
      @JsonKey(name: 'proje_bilgileri') List<ProjeBilgisiModel> projeBilgileri,
      @JsonKey(name: 'tez_bilgileri') List<TezBilgisiModel> tezBilgileri,
      @JsonKey(name: 'arastirma_raporlari')
      List<ArastirmaRaporuModel> arastirmaRaporlari,
      @JsonKey(name: 'tez_izleme_sinavlari')
      List<TezIzlemeSinaviModel> tezIzlemeSinavlari,
      @JsonKey(name: 'tez_savunma_sinavlari')
      List<TezSavunmaSinaviModel> tezSavunmaSinavlari,
      @JsonKey(name: 'fetched_at') String? fetchedAt});

  $GenelBilgilerModelCopyWith<$Res> get genelBilgiler;
}

/// @nodoc
class _$StudentFileResponseCopyWithImpl<$Res, $Val extends StudentFileResponse>
    implements $StudentFileResponseCopyWith<$Res> {
  _$StudentFileResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? genelBilgiler = null,
    Object? egitimBilgileri = null,
    Object? cezaBilgileri = null,
    Object? hazirlikDurumu = null,
    Object? bursVeBelgeler = null,
    Object? kulupToplulukEtk = null,
    Object? digerBilgilerEtk = null,
    Object? kayitDondurma = null,
    Object? onurYuksekOnur = null,
    Object? yonetimKuruluKarar = null,
    Object? seminerBilgileri = null,
    Object? yeterlilikBilgileri = null,
    Object? projeBilgileri = null,
    Object? tezBilgileri = null,
    Object? arastirmaRaporlari = null,
    Object? tezIzlemeSinavlari = null,
    Object? tezSavunmaSinavlari = null,
    Object? fetchedAt = freezed,
  }) {
    return _then(_value.copyWith(
      genelBilgiler: null == genelBilgiler
          ? _value.genelBilgiler
          : genelBilgiler // ignore: cast_nullable_to_non_nullable
              as GenelBilgilerModel,
      egitimBilgileri: null == egitimBilgileri
          ? _value.egitimBilgileri
          : egitimBilgileri // ignore: cast_nullable_to_non_nullable
              as List<EgitimBilgisiModel>,
      cezaBilgileri: null == cezaBilgileri
          ? _value.cezaBilgileri
          : cezaBilgileri // ignore: cast_nullable_to_non_nullable
              as List<CezaBilgisiModel>,
      hazirlikDurumu: null == hazirlikDurumu
          ? _value.hazirlikDurumu
          : hazirlikDurumu // ignore: cast_nullable_to_non_nullable
              as List<HazirlikDurumuModel>,
      bursVeBelgeler: null == bursVeBelgeler
          ? _value.bursVeBelgeler
          : bursVeBelgeler // ignore: cast_nullable_to_non_nullable
              as List<BursVeBelgeModel>,
      kulupToplulukEtk: null == kulupToplulukEtk
          ? _value.kulupToplulukEtk
          : kulupToplulukEtk // ignore: cast_nullable_to_non_nullable
              as List<KulupToplulukEtkModel>,
      digerBilgilerEtk: null == digerBilgilerEtk
          ? _value.digerBilgilerEtk
          : digerBilgilerEtk // ignore: cast_nullable_to_non_nullable
              as List<DigerBilgilerEtkModel>,
      kayitDondurma: null == kayitDondurma
          ? _value.kayitDondurma
          : kayitDondurma // ignore: cast_nullable_to_non_nullable
              as List<KayitDondurmaModel>,
      onurYuksekOnur: null == onurYuksekOnur
          ? _value.onurYuksekOnur
          : onurYuksekOnur // ignore: cast_nullable_to_non_nullable
              as List<OnurYuksekOnurModel>,
      yonetimKuruluKarar: null == yonetimKuruluKarar
          ? _value.yonetimKuruluKarar
          : yonetimKuruluKarar // ignore: cast_nullable_to_non_nullable
              as List<YonetimKuruluKararModel>,
      seminerBilgileri: null == seminerBilgileri
          ? _value.seminerBilgileri
          : seminerBilgileri // ignore: cast_nullable_to_non_nullable
              as List<SeminerBilgisiModel>,
      yeterlilikBilgileri: null == yeterlilikBilgileri
          ? _value.yeterlilikBilgileri
          : yeterlilikBilgileri // ignore: cast_nullable_to_non_nullable
              as List<YeterlilikBilgisiModel>,
      projeBilgileri: null == projeBilgileri
          ? _value.projeBilgileri
          : projeBilgileri // ignore: cast_nullable_to_non_nullable
              as List<ProjeBilgisiModel>,
      tezBilgileri: null == tezBilgileri
          ? _value.tezBilgileri
          : tezBilgileri // ignore: cast_nullable_to_non_nullable
              as List<TezBilgisiModel>,
      arastirmaRaporlari: null == arastirmaRaporlari
          ? _value.arastirmaRaporlari
          : arastirmaRaporlari // ignore: cast_nullable_to_non_nullable
              as List<ArastirmaRaporuModel>,
      tezIzlemeSinavlari: null == tezIzlemeSinavlari
          ? _value.tezIzlemeSinavlari
          : tezIzlemeSinavlari // ignore: cast_nullable_to_non_nullable
              as List<TezIzlemeSinaviModel>,
      tezSavunmaSinavlari: null == tezSavunmaSinavlari
          ? _value.tezSavunmaSinavlari
          : tezSavunmaSinavlari // ignore: cast_nullable_to_non_nullable
              as List<TezSavunmaSinaviModel>,
      fetchedAt: freezed == fetchedAt
          ? _value.fetchedAt
          : fetchedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $GenelBilgilerModelCopyWith<$Res> get genelBilgiler {
    return $GenelBilgilerModelCopyWith<$Res>(_value.genelBilgiler, (value) {
      return _then(_value.copyWith(genelBilgiler: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StudentFileResponseImplCopyWith<$Res>
    implements $StudentFileResponseCopyWith<$Res> {
  factory _$$StudentFileResponseImplCopyWith(_$StudentFileResponseImpl value,
          $Res Function(_$StudentFileResponseImpl) then) =
      __$$StudentFileResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'genel_bilgiler') GenelBilgilerModel genelBilgiler,
      @JsonKey(name: 'egitim_bilgileri')
      List<EgitimBilgisiModel> egitimBilgileri,
      @JsonKey(name: 'ceza_bilgileri') List<CezaBilgisiModel> cezaBilgileri,
      @JsonKey(name: 'hazirlik_durumu')
      List<HazirlikDurumuModel> hazirlikDurumu,
      @JsonKey(name: 'burs_ve_belgeler') List<BursVeBelgeModel> bursVeBelgeler,
      @JsonKey(name: 'kulup_topluluk_etk')
      List<KulupToplulukEtkModel> kulupToplulukEtk,
      @JsonKey(name: 'diger_bilgiler_etk')
      List<DigerBilgilerEtkModel> digerBilgilerEtk,
      @JsonKey(name: 'kayit_dondurma') List<KayitDondurmaModel> kayitDondurma,
      @JsonKey(name: 'onur_yuksek_onur')
      List<OnurYuksekOnurModel> onurYuksekOnur,
      @JsonKey(name: 'yonetim_kurulu_karar')
      List<YonetimKuruluKararModel> yonetimKuruluKarar,
      @JsonKey(name: 'seminer_bilgileri')
      List<SeminerBilgisiModel> seminerBilgileri,
      @JsonKey(name: 'yeterlilik_bilgileri')
      List<YeterlilikBilgisiModel> yeterlilikBilgileri,
      @JsonKey(name: 'proje_bilgileri') List<ProjeBilgisiModel> projeBilgileri,
      @JsonKey(name: 'tez_bilgileri') List<TezBilgisiModel> tezBilgileri,
      @JsonKey(name: 'arastirma_raporlari')
      List<ArastirmaRaporuModel> arastirmaRaporlari,
      @JsonKey(name: 'tez_izleme_sinavlari')
      List<TezIzlemeSinaviModel> tezIzlemeSinavlari,
      @JsonKey(name: 'tez_savunma_sinavlari')
      List<TezSavunmaSinaviModel> tezSavunmaSinavlari,
      @JsonKey(name: 'fetched_at') String? fetchedAt});

  @override
  $GenelBilgilerModelCopyWith<$Res> get genelBilgiler;
}

/// @nodoc
class __$$StudentFileResponseImplCopyWithImpl<$Res>
    extends _$StudentFileResponseCopyWithImpl<$Res, _$StudentFileResponseImpl>
    implements _$$StudentFileResponseImplCopyWith<$Res> {
  __$$StudentFileResponseImplCopyWithImpl(_$StudentFileResponseImpl _value,
      $Res Function(_$StudentFileResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? genelBilgiler = null,
    Object? egitimBilgileri = null,
    Object? cezaBilgileri = null,
    Object? hazirlikDurumu = null,
    Object? bursVeBelgeler = null,
    Object? kulupToplulukEtk = null,
    Object? digerBilgilerEtk = null,
    Object? kayitDondurma = null,
    Object? onurYuksekOnur = null,
    Object? yonetimKuruluKarar = null,
    Object? seminerBilgileri = null,
    Object? yeterlilikBilgileri = null,
    Object? projeBilgileri = null,
    Object? tezBilgileri = null,
    Object? arastirmaRaporlari = null,
    Object? tezIzlemeSinavlari = null,
    Object? tezSavunmaSinavlari = null,
    Object? fetchedAt = freezed,
  }) {
    return _then(_$StudentFileResponseImpl(
      genelBilgiler: null == genelBilgiler
          ? _value.genelBilgiler
          : genelBilgiler // ignore: cast_nullable_to_non_nullable
              as GenelBilgilerModel,
      egitimBilgileri: null == egitimBilgileri
          ? _value._egitimBilgileri
          : egitimBilgileri // ignore: cast_nullable_to_non_nullable
              as List<EgitimBilgisiModel>,
      cezaBilgileri: null == cezaBilgileri
          ? _value._cezaBilgileri
          : cezaBilgileri // ignore: cast_nullable_to_non_nullable
              as List<CezaBilgisiModel>,
      hazirlikDurumu: null == hazirlikDurumu
          ? _value._hazirlikDurumu
          : hazirlikDurumu // ignore: cast_nullable_to_non_nullable
              as List<HazirlikDurumuModel>,
      bursVeBelgeler: null == bursVeBelgeler
          ? _value._bursVeBelgeler
          : bursVeBelgeler // ignore: cast_nullable_to_non_nullable
              as List<BursVeBelgeModel>,
      kulupToplulukEtk: null == kulupToplulukEtk
          ? _value._kulupToplulukEtk
          : kulupToplulukEtk // ignore: cast_nullable_to_non_nullable
              as List<KulupToplulukEtkModel>,
      digerBilgilerEtk: null == digerBilgilerEtk
          ? _value._digerBilgilerEtk
          : digerBilgilerEtk // ignore: cast_nullable_to_non_nullable
              as List<DigerBilgilerEtkModel>,
      kayitDondurma: null == kayitDondurma
          ? _value._kayitDondurma
          : kayitDondurma // ignore: cast_nullable_to_non_nullable
              as List<KayitDondurmaModel>,
      onurYuksekOnur: null == onurYuksekOnur
          ? _value._onurYuksekOnur
          : onurYuksekOnur // ignore: cast_nullable_to_non_nullable
              as List<OnurYuksekOnurModel>,
      yonetimKuruluKarar: null == yonetimKuruluKarar
          ? _value._yonetimKuruluKarar
          : yonetimKuruluKarar // ignore: cast_nullable_to_non_nullable
              as List<YonetimKuruluKararModel>,
      seminerBilgileri: null == seminerBilgileri
          ? _value._seminerBilgileri
          : seminerBilgileri // ignore: cast_nullable_to_non_nullable
              as List<SeminerBilgisiModel>,
      yeterlilikBilgileri: null == yeterlilikBilgileri
          ? _value._yeterlilikBilgileri
          : yeterlilikBilgileri // ignore: cast_nullable_to_non_nullable
              as List<YeterlilikBilgisiModel>,
      projeBilgileri: null == projeBilgileri
          ? _value._projeBilgileri
          : projeBilgileri // ignore: cast_nullable_to_non_nullable
              as List<ProjeBilgisiModel>,
      tezBilgileri: null == tezBilgileri
          ? _value._tezBilgileri
          : tezBilgileri // ignore: cast_nullable_to_non_nullable
              as List<TezBilgisiModel>,
      arastirmaRaporlari: null == arastirmaRaporlari
          ? _value._arastirmaRaporlari
          : arastirmaRaporlari // ignore: cast_nullable_to_non_nullable
              as List<ArastirmaRaporuModel>,
      tezIzlemeSinavlari: null == tezIzlemeSinavlari
          ? _value._tezIzlemeSinavlari
          : tezIzlemeSinavlari // ignore: cast_nullable_to_non_nullable
              as List<TezIzlemeSinaviModel>,
      tezSavunmaSinavlari: null == tezSavunmaSinavlari
          ? _value._tezSavunmaSinavlari
          : tezSavunmaSinavlari // ignore: cast_nullable_to_non_nullable
              as List<TezSavunmaSinaviModel>,
      fetchedAt: freezed == fetchedAt
          ? _value.fetchedAt
          : fetchedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentFileResponseImpl implements _StudentFileResponse {
  const _$StudentFileResponseImpl(
      {@JsonKey(name: 'genel_bilgiler') required this.genelBilgiler,
      @JsonKey(name: 'egitim_bilgileri')
      required final List<EgitimBilgisiModel> egitimBilgileri,
      @JsonKey(name: 'ceza_bilgileri')
      required final List<CezaBilgisiModel> cezaBilgileri,
      @JsonKey(name: 'hazirlik_durumu')
      required final List<HazirlikDurumuModel> hazirlikDurumu,
      @JsonKey(name: 'burs_ve_belgeler')
      required final List<BursVeBelgeModel> bursVeBelgeler,
      @JsonKey(name: 'kulup_topluluk_etk')
      required final List<KulupToplulukEtkModel> kulupToplulukEtk,
      @JsonKey(name: 'diger_bilgiler_etk')
      required final List<DigerBilgilerEtkModel> digerBilgilerEtk,
      @JsonKey(name: 'kayit_dondurma')
      required final List<KayitDondurmaModel> kayitDondurma,
      @JsonKey(name: 'onur_yuksek_onur')
      required final List<OnurYuksekOnurModel> onurYuksekOnur,
      @JsonKey(name: 'yonetim_kurulu_karar')
      required final List<YonetimKuruluKararModel> yonetimKuruluKarar,
      @JsonKey(name: 'seminer_bilgileri')
      required final List<SeminerBilgisiModel> seminerBilgileri,
      @JsonKey(name: 'yeterlilik_bilgileri')
      required final List<YeterlilikBilgisiModel> yeterlilikBilgileri,
      @JsonKey(name: 'proje_bilgileri')
      required final List<ProjeBilgisiModel> projeBilgileri,
      @JsonKey(name: 'tez_bilgileri')
      required final List<TezBilgisiModel> tezBilgileri,
      @JsonKey(name: 'arastirma_raporlari')
      required final List<ArastirmaRaporuModel> arastirmaRaporlari,
      @JsonKey(name: 'tez_izleme_sinavlari')
      required final List<TezIzlemeSinaviModel> tezIzlemeSinavlari,
      @JsonKey(name: 'tez_savunma_sinavlari')
      required final List<TezSavunmaSinaviModel> tezSavunmaSinavlari,
      @JsonKey(name: 'fetched_at') this.fetchedAt})
      : _egitimBilgileri = egitimBilgileri,
        _cezaBilgileri = cezaBilgileri,
        _hazirlikDurumu = hazirlikDurumu,
        _bursVeBelgeler = bursVeBelgeler,
        _kulupToplulukEtk = kulupToplulukEtk,
        _digerBilgilerEtk = digerBilgilerEtk,
        _kayitDondurma = kayitDondurma,
        _onurYuksekOnur = onurYuksekOnur,
        _yonetimKuruluKarar = yonetimKuruluKarar,
        _seminerBilgileri = seminerBilgileri,
        _yeterlilikBilgileri = yeterlilikBilgileri,
        _projeBilgileri = projeBilgileri,
        _tezBilgileri = tezBilgileri,
        _arastirmaRaporlari = arastirmaRaporlari,
        _tezIzlemeSinavlari = tezIzlemeSinavlari,
        _tezSavunmaSinavlari = tezSavunmaSinavlari;

  factory _$StudentFileResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentFileResponseImplFromJson(json);

  @override
  @JsonKey(name: 'genel_bilgiler')
  final GenelBilgilerModel genelBilgiler;
  final List<EgitimBilgisiModel> _egitimBilgileri;
  @override
  @JsonKey(name: 'egitim_bilgileri')
  List<EgitimBilgisiModel> get egitimBilgileri {
    if (_egitimBilgileri is EqualUnmodifiableListView) return _egitimBilgileri;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_egitimBilgileri);
  }

  final List<CezaBilgisiModel> _cezaBilgileri;
  @override
  @JsonKey(name: 'ceza_bilgileri')
  List<CezaBilgisiModel> get cezaBilgileri {
    if (_cezaBilgileri is EqualUnmodifiableListView) return _cezaBilgileri;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cezaBilgileri);
  }

  final List<HazirlikDurumuModel> _hazirlikDurumu;
  @override
  @JsonKey(name: 'hazirlik_durumu')
  List<HazirlikDurumuModel> get hazirlikDurumu {
    if (_hazirlikDurumu is EqualUnmodifiableListView) return _hazirlikDurumu;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_hazirlikDurumu);
  }

  final List<BursVeBelgeModel> _bursVeBelgeler;
  @override
  @JsonKey(name: 'burs_ve_belgeler')
  List<BursVeBelgeModel> get bursVeBelgeler {
    if (_bursVeBelgeler is EqualUnmodifiableListView) return _bursVeBelgeler;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bursVeBelgeler);
  }

  final List<KulupToplulukEtkModel> _kulupToplulukEtk;
  @override
  @JsonKey(name: 'kulup_topluluk_etk')
  List<KulupToplulukEtkModel> get kulupToplulukEtk {
    if (_kulupToplulukEtk is EqualUnmodifiableListView)
      return _kulupToplulukEtk;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_kulupToplulukEtk);
  }

  final List<DigerBilgilerEtkModel> _digerBilgilerEtk;
  @override
  @JsonKey(name: 'diger_bilgiler_etk')
  List<DigerBilgilerEtkModel> get digerBilgilerEtk {
    if (_digerBilgilerEtk is EqualUnmodifiableListView)
      return _digerBilgilerEtk;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_digerBilgilerEtk);
  }

  final List<KayitDondurmaModel> _kayitDondurma;
  @override
  @JsonKey(name: 'kayit_dondurma')
  List<KayitDondurmaModel> get kayitDondurma {
    if (_kayitDondurma is EqualUnmodifiableListView) return _kayitDondurma;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_kayitDondurma);
  }

  final List<OnurYuksekOnurModel> _onurYuksekOnur;
  @override
  @JsonKey(name: 'onur_yuksek_onur')
  List<OnurYuksekOnurModel> get onurYuksekOnur {
    if (_onurYuksekOnur is EqualUnmodifiableListView) return _onurYuksekOnur;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_onurYuksekOnur);
  }

  final List<YonetimKuruluKararModel> _yonetimKuruluKarar;
  @override
  @JsonKey(name: 'yonetim_kurulu_karar')
  List<YonetimKuruluKararModel> get yonetimKuruluKarar {
    if (_yonetimKuruluKarar is EqualUnmodifiableListView)
      return _yonetimKuruluKarar;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_yonetimKuruluKarar);
  }

  final List<SeminerBilgisiModel> _seminerBilgileri;
  @override
  @JsonKey(name: 'seminer_bilgileri')
  List<SeminerBilgisiModel> get seminerBilgileri {
    if (_seminerBilgileri is EqualUnmodifiableListView)
      return _seminerBilgileri;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_seminerBilgileri);
  }

  final List<YeterlilikBilgisiModel> _yeterlilikBilgileri;
  @override
  @JsonKey(name: 'yeterlilik_bilgileri')
  List<YeterlilikBilgisiModel> get yeterlilikBilgileri {
    if (_yeterlilikBilgileri is EqualUnmodifiableListView)
      return _yeterlilikBilgileri;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_yeterlilikBilgileri);
  }

  final List<ProjeBilgisiModel> _projeBilgileri;
  @override
  @JsonKey(name: 'proje_bilgileri')
  List<ProjeBilgisiModel> get projeBilgileri {
    if (_projeBilgileri is EqualUnmodifiableListView) return _projeBilgileri;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_projeBilgileri);
  }

  final List<TezBilgisiModel> _tezBilgileri;
  @override
  @JsonKey(name: 'tez_bilgileri')
  List<TezBilgisiModel> get tezBilgileri {
    if (_tezBilgileri is EqualUnmodifiableListView) return _tezBilgileri;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tezBilgileri);
  }

  final List<ArastirmaRaporuModel> _arastirmaRaporlari;
  @override
  @JsonKey(name: 'arastirma_raporlari')
  List<ArastirmaRaporuModel> get arastirmaRaporlari {
    if (_arastirmaRaporlari is EqualUnmodifiableListView)
      return _arastirmaRaporlari;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_arastirmaRaporlari);
  }

  final List<TezIzlemeSinaviModel> _tezIzlemeSinavlari;
  @override
  @JsonKey(name: 'tez_izleme_sinavlari')
  List<TezIzlemeSinaviModel> get tezIzlemeSinavlari {
    if (_tezIzlemeSinavlari is EqualUnmodifiableListView)
      return _tezIzlemeSinavlari;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tezIzlemeSinavlari);
  }

  final List<TezSavunmaSinaviModel> _tezSavunmaSinavlari;
  @override
  @JsonKey(name: 'tez_savunma_sinavlari')
  List<TezSavunmaSinaviModel> get tezSavunmaSinavlari {
    if (_tezSavunmaSinavlari is EqualUnmodifiableListView)
      return _tezSavunmaSinavlari;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tezSavunmaSinavlari);
  }

  @override
  @JsonKey(name: 'fetched_at')
  final String? fetchedAt;

  @override
  String toString() {
    return 'StudentFileResponse(genelBilgiler: $genelBilgiler, egitimBilgileri: $egitimBilgileri, cezaBilgileri: $cezaBilgileri, hazirlikDurumu: $hazirlikDurumu, bursVeBelgeler: $bursVeBelgeler, kulupToplulukEtk: $kulupToplulukEtk, digerBilgilerEtk: $digerBilgilerEtk, kayitDondurma: $kayitDondurma, onurYuksekOnur: $onurYuksekOnur, yonetimKuruluKarar: $yonetimKuruluKarar, seminerBilgileri: $seminerBilgileri, yeterlilikBilgileri: $yeterlilikBilgileri, projeBilgileri: $projeBilgileri, tezBilgileri: $tezBilgileri, arastirmaRaporlari: $arastirmaRaporlari, tezIzlemeSinavlari: $tezIzlemeSinavlari, tezSavunmaSinavlari: $tezSavunmaSinavlari, fetchedAt: $fetchedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentFileResponseImpl &&
            (identical(other.genelBilgiler, genelBilgiler) ||
                other.genelBilgiler == genelBilgiler) &&
            const DeepCollectionEquality()
                .equals(other._egitimBilgileri, _egitimBilgileri) &&
            const DeepCollectionEquality()
                .equals(other._cezaBilgileri, _cezaBilgileri) &&
            const DeepCollectionEquality()
                .equals(other._hazirlikDurumu, _hazirlikDurumu) &&
            const DeepCollectionEquality()
                .equals(other._bursVeBelgeler, _bursVeBelgeler) &&
            const DeepCollectionEquality()
                .equals(other._kulupToplulukEtk, _kulupToplulukEtk) &&
            const DeepCollectionEquality()
                .equals(other._digerBilgilerEtk, _digerBilgilerEtk) &&
            const DeepCollectionEquality()
                .equals(other._kayitDondurma, _kayitDondurma) &&
            const DeepCollectionEquality()
                .equals(other._onurYuksekOnur, _onurYuksekOnur) &&
            const DeepCollectionEquality()
                .equals(other._yonetimKuruluKarar, _yonetimKuruluKarar) &&
            const DeepCollectionEquality()
                .equals(other._seminerBilgileri, _seminerBilgileri) &&
            const DeepCollectionEquality()
                .equals(other._yeterlilikBilgileri, _yeterlilikBilgileri) &&
            const DeepCollectionEquality()
                .equals(other._projeBilgileri, _projeBilgileri) &&
            const DeepCollectionEquality()
                .equals(other._tezBilgileri, _tezBilgileri) &&
            const DeepCollectionEquality()
                .equals(other._arastirmaRaporlari, _arastirmaRaporlari) &&
            const DeepCollectionEquality()
                .equals(other._tezIzlemeSinavlari, _tezIzlemeSinavlari) &&
            const DeepCollectionEquality()
                .equals(other._tezSavunmaSinavlari, _tezSavunmaSinavlari) &&
            (identical(other.fetchedAt, fetchedAt) ||
                other.fetchedAt == fetchedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      genelBilgiler,
      const DeepCollectionEquality().hash(_egitimBilgileri),
      const DeepCollectionEquality().hash(_cezaBilgileri),
      const DeepCollectionEquality().hash(_hazirlikDurumu),
      const DeepCollectionEquality().hash(_bursVeBelgeler),
      const DeepCollectionEquality().hash(_kulupToplulukEtk),
      const DeepCollectionEquality().hash(_digerBilgilerEtk),
      const DeepCollectionEquality().hash(_kayitDondurma),
      const DeepCollectionEquality().hash(_onurYuksekOnur),
      const DeepCollectionEquality().hash(_yonetimKuruluKarar),
      const DeepCollectionEquality().hash(_seminerBilgileri),
      const DeepCollectionEquality().hash(_yeterlilikBilgileri),
      const DeepCollectionEquality().hash(_projeBilgileri),
      const DeepCollectionEquality().hash(_tezBilgileri),
      const DeepCollectionEquality().hash(_arastirmaRaporlari),
      const DeepCollectionEquality().hash(_tezIzlemeSinavlari),
      const DeepCollectionEquality().hash(_tezSavunmaSinavlari),
      fetchedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentFileResponseImplCopyWith<_$StudentFileResponseImpl> get copyWith =>
      __$$StudentFileResponseImplCopyWithImpl<_$StudentFileResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentFileResponseImplToJson(
      this,
    );
  }
}

abstract class _StudentFileResponse implements StudentFileResponse {
  const factory _StudentFileResponse(
          {@JsonKey(name: 'genel_bilgiler')
          required final GenelBilgilerModel genelBilgiler,
          @JsonKey(name: 'egitim_bilgileri')
          required final List<EgitimBilgisiModel> egitimBilgileri,
          @JsonKey(name: 'ceza_bilgileri')
          required final List<CezaBilgisiModel> cezaBilgileri,
          @JsonKey(name: 'hazirlik_durumu')
          required final List<HazirlikDurumuModel> hazirlikDurumu,
          @JsonKey(name: 'burs_ve_belgeler')
          required final List<BursVeBelgeModel> bursVeBelgeler,
          @JsonKey(name: 'kulup_topluluk_etk')
          required final List<KulupToplulukEtkModel> kulupToplulukEtk,
          @JsonKey(name: 'diger_bilgiler_etk')
          required final List<DigerBilgilerEtkModel> digerBilgilerEtk,
          @JsonKey(name: 'kayit_dondurma')
          required final List<KayitDondurmaModel> kayitDondurma,
          @JsonKey(name: 'onur_yuksek_onur')
          required final List<OnurYuksekOnurModel> onurYuksekOnur,
          @JsonKey(name: 'yonetim_kurulu_karar')
          required final List<YonetimKuruluKararModel> yonetimKuruluKarar,
          @JsonKey(name: 'seminer_bilgileri')
          required final List<SeminerBilgisiModel> seminerBilgileri,
          @JsonKey(name: 'yeterlilik_bilgileri')
          required final List<YeterlilikBilgisiModel> yeterlilikBilgileri,
          @JsonKey(name: 'proje_bilgileri')
          required final List<ProjeBilgisiModel> projeBilgileri,
          @JsonKey(name: 'tez_bilgileri')
          required final List<TezBilgisiModel> tezBilgileri,
          @JsonKey(name: 'arastirma_raporlari')
          required final List<ArastirmaRaporuModel> arastirmaRaporlari,
          @JsonKey(name: 'tez_izleme_sinavlari')
          required final List<TezIzlemeSinaviModel> tezIzlemeSinavlari,
          @JsonKey(name: 'tez_savunma_sinavlari')
          required final List<TezSavunmaSinaviModel> tezSavunmaSinavlari,
          @JsonKey(name: 'fetched_at') final String? fetchedAt}) =
      _$StudentFileResponseImpl;

  factory _StudentFileResponse.fromJson(Map<String, dynamic> json) =
      _$StudentFileResponseImpl.fromJson;

  @override
  @JsonKey(name: 'genel_bilgiler')
  GenelBilgilerModel get genelBilgiler;
  @override
  @JsonKey(name: 'egitim_bilgileri')
  List<EgitimBilgisiModel> get egitimBilgileri;
  @override
  @JsonKey(name: 'ceza_bilgileri')
  List<CezaBilgisiModel> get cezaBilgileri;
  @override
  @JsonKey(name: 'hazirlik_durumu')
  List<HazirlikDurumuModel> get hazirlikDurumu;
  @override
  @JsonKey(name: 'burs_ve_belgeler')
  List<BursVeBelgeModel> get bursVeBelgeler;
  @override
  @JsonKey(name: 'kulup_topluluk_etk')
  List<KulupToplulukEtkModel> get kulupToplulukEtk;
  @override
  @JsonKey(name: 'diger_bilgiler_etk')
  List<DigerBilgilerEtkModel> get digerBilgilerEtk;
  @override
  @JsonKey(name: 'kayit_dondurma')
  List<KayitDondurmaModel> get kayitDondurma;
  @override
  @JsonKey(name: 'onur_yuksek_onur')
  List<OnurYuksekOnurModel> get onurYuksekOnur;
  @override
  @JsonKey(name: 'yonetim_kurulu_karar')
  List<YonetimKuruluKararModel> get yonetimKuruluKarar;
  @override
  @JsonKey(name: 'seminer_bilgileri')
  List<SeminerBilgisiModel> get seminerBilgileri;
  @override
  @JsonKey(name: 'yeterlilik_bilgileri')
  List<YeterlilikBilgisiModel> get yeterlilikBilgileri;
  @override
  @JsonKey(name: 'proje_bilgileri')
  List<ProjeBilgisiModel> get projeBilgileri;
  @override
  @JsonKey(name: 'tez_bilgileri')
  List<TezBilgisiModel> get tezBilgileri;
  @override
  @JsonKey(name: 'arastirma_raporlari')
  List<ArastirmaRaporuModel> get arastirmaRaporlari;
  @override
  @JsonKey(name: 'tez_izleme_sinavlari')
  List<TezIzlemeSinaviModel> get tezIzlemeSinavlari;
  @override
  @JsonKey(name: 'tez_savunma_sinavlari')
  List<TezSavunmaSinaviModel> get tezSavunmaSinavlari;
  @override
  @JsonKey(name: 'fetched_at')
  String? get fetchedAt;
  @override
  @JsonKey(ignore: true)
  _$$StudentFileResponseImplCopyWith<_$StudentFileResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GenelBilgilerModel _$GenelBilgilerModelFromJson(Map<String, dynamic> json) {
  return _GenelBilgilerModel.fromJson(json);
}

/// @nodoc
mixin _$GenelBilgilerModel {
  @JsonKey(name: 'program_normal_azami_sure')
  String get programNormalAzamiSure => throw _privateConstructorUsedError;
  @JsonKey(name: 'cap_kaydi')
  String get capKaydi => throw _privateConstructorUsedError;
  @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
  String get kayitTarihiOgrenciSinif => throw _privateConstructorUsedError;
  @JsonKey(name: 'yan_dal_kaydi')
  String get yanDalKaydi => throw _privateConstructorUsedError;
  @JsonKey(name: 'okudugu_yil')
  String get okuduguYil => throw _privateConstructorUsedError;
  @JsonKey(name: 'ceza_durumu')
  String get cezaDurumu => throw _privateConstructorUsedError;
  @JsonKey(name: 'yeni_kanuna_gore')
  String get yeniKanunaGore => throw _privateConstructorUsedError;
  @JsonKey(name: 'kayit_dondurma')
  String get kayitDondurma => throw _privateConstructorUsedError;
  @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
  String get aktifDonemDersKayitSayisi => throw _privateConstructorUsedError;
  @JsonKey(name: 'katki_ogrenim_ucreti')
  String get katkiOgrenimUcreti => throw _privateConstructorUsedError;
  @JsonKey(name: 'tez_seminer_sayisi')
  String get tezSeminerSayisi => throw _privateConstructorUsedError;
  @JsonKey(name: 'degisim_programi_ks')
  String get degisimProgramiKs => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GenelBilgilerModelCopyWith<GenelBilgilerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenelBilgilerModelCopyWith<$Res> {
  factory $GenelBilgilerModelCopyWith(
          GenelBilgilerModel value, $Res Function(GenelBilgilerModel) then) =
      _$GenelBilgilerModelCopyWithImpl<$Res, GenelBilgilerModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'program_normal_azami_sure')
      String programNormalAzamiSure,
      @JsonKey(name: 'cap_kaydi') String capKaydi,
      @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
      String kayitTarihiOgrenciSinif,
      @JsonKey(name: 'yan_dal_kaydi') String yanDalKaydi,
      @JsonKey(name: 'okudugu_yil') String okuduguYil,
      @JsonKey(name: 'ceza_durumu') String cezaDurumu,
      @JsonKey(name: 'yeni_kanuna_gore') String yeniKanunaGore,
      @JsonKey(name: 'kayit_dondurma') String kayitDondurma,
      @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
      String aktifDonemDersKayitSayisi,
      @JsonKey(name: 'katki_ogrenim_ucreti') String katkiOgrenimUcreti,
      @JsonKey(name: 'tez_seminer_sayisi') String tezSeminerSayisi,
      @JsonKey(name: 'degisim_programi_ks') String degisimProgramiKs});
}

/// @nodoc
class _$GenelBilgilerModelCopyWithImpl<$Res, $Val extends GenelBilgilerModel>
    implements $GenelBilgilerModelCopyWith<$Res> {
  _$GenelBilgilerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? programNormalAzamiSure = null,
    Object? capKaydi = null,
    Object? kayitTarihiOgrenciSinif = null,
    Object? yanDalKaydi = null,
    Object? okuduguYil = null,
    Object? cezaDurumu = null,
    Object? yeniKanunaGore = null,
    Object? kayitDondurma = null,
    Object? aktifDonemDersKayitSayisi = null,
    Object? katkiOgrenimUcreti = null,
    Object? tezSeminerSayisi = null,
    Object? degisimProgramiKs = null,
  }) {
    return _then(_value.copyWith(
      programNormalAzamiSure: null == programNormalAzamiSure
          ? _value.programNormalAzamiSure
          : programNormalAzamiSure // ignore: cast_nullable_to_non_nullable
              as String,
      capKaydi: null == capKaydi
          ? _value.capKaydi
          : capKaydi // ignore: cast_nullable_to_non_nullable
              as String,
      kayitTarihiOgrenciSinif: null == kayitTarihiOgrenciSinif
          ? _value.kayitTarihiOgrenciSinif
          : kayitTarihiOgrenciSinif // ignore: cast_nullable_to_non_nullable
              as String,
      yanDalKaydi: null == yanDalKaydi
          ? _value.yanDalKaydi
          : yanDalKaydi // ignore: cast_nullable_to_non_nullable
              as String,
      okuduguYil: null == okuduguYil
          ? _value.okuduguYil
          : okuduguYil // ignore: cast_nullable_to_non_nullable
              as String,
      cezaDurumu: null == cezaDurumu
          ? _value.cezaDurumu
          : cezaDurumu // ignore: cast_nullable_to_non_nullable
              as String,
      yeniKanunaGore: null == yeniKanunaGore
          ? _value.yeniKanunaGore
          : yeniKanunaGore // ignore: cast_nullable_to_non_nullable
              as String,
      kayitDondurma: null == kayitDondurma
          ? _value.kayitDondurma
          : kayitDondurma // ignore: cast_nullable_to_non_nullable
              as String,
      aktifDonemDersKayitSayisi: null == aktifDonemDersKayitSayisi
          ? _value.aktifDonemDersKayitSayisi
          : aktifDonemDersKayitSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      katkiOgrenimUcreti: null == katkiOgrenimUcreti
          ? _value.katkiOgrenimUcreti
          : katkiOgrenimUcreti // ignore: cast_nullable_to_non_nullable
              as String,
      tezSeminerSayisi: null == tezSeminerSayisi
          ? _value.tezSeminerSayisi
          : tezSeminerSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      degisimProgramiKs: null == degisimProgramiKs
          ? _value.degisimProgramiKs
          : degisimProgramiKs // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GenelBilgilerModelImplCopyWith<$Res>
    implements $GenelBilgilerModelCopyWith<$Res> {
  factory _$$GenelBilgilerModelImplCopyWith(_$GenelBilgilerModelImpl value,
          $Res Function(_$GenelBilgilerModelImpl) then) =
      __$$GenelBilgilerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'program_normal_azami_sure')
      String programNormalAzamiSure,
      @JsonKey(name: 'cap_kaydi') String capKaydi,
      @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
      String kayitTarihiOgrenciSinif,
      @JsonKey(name: 'yan_dal_kaydi') String yanDalKaydi,
      @JsonKey(name: 'okudugu_yil') String okuduguYil,
      @JsonKey(name: 'ceza_durumu') String cezaDurumu,
      @JsonKey(name: 'yeni_kanuna_gore') String yeniKanunaGore,
      @JsonKey(name: 'kayit_dondurma') String kayitDondurma,
      @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
      String aktifDonemDersKayitSayisi,
      @JsonKey(name: 'katki_ogrenim_ucreti') String katkiOgrenimUcreti,
      @JsonKey(name: 'tez_seminer_sayisi') String tezSeminerSayisi,
      @JsonKey(name: 'degisim_programi_ks') String degisimProgramiKs});
}

/// @nodoc
class __$$GenelBilgilerModelImplCopyWithImpl<$Res>
    extends _$GenelBilgilerModelCopyWithImpl<$Res, _$GenelBilgilerModelImpl>
    implements _$$GenelBilgilerModelImplCopyWith<$Res> {
  __$$GenelBilgilerModelImplCopyWithImpl(_$GenelBilgilerModelImpl _value,
      $Res Function(_$GenelBilgilerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? programNormalAzamiSure = null,
    Object? capKaydi = null,
    Object? kayitTarihiOgrenciSinif = null,
    Object? yanDalKaydi = null,
    Object? okuduguYil = null,
    Object? cezaDurumu = null,
    Object? yeniKanunaGore = null,
    Object? kayitDondurma = null,
    Object? aktifDonemDersKayitSayisi = null,
    Object? katkiOgrenimUcreti = null,
    Object? tezSeminerSayisi = null,
    Object? degisimProgramiKs = null,
  }) {
    return _then(_$GenelBilgilerModelImpl(
      programNormalAzamiSure: null == programNormalAzamiSure
          ? _value.programNormalAzamiSure
          : programNormalAzamiSure // ignore: cast_nullable_to_non_nullable
              as String,
      capKaydi: null == capKaydi
          ? _value.capKaydi
          : capKaydi // ignore: cast_nullable_to_non_nullable
              as String,
      kayitTarihiOgrenciSinif: null == kayitTarihiOgrenciSinif
          ? _value.kayitTarihiOgrenciSinif
          : kayitTarihiOgrenciSinif // ignore: cast_nullable_to_non_nullable
              as String,
      yanDalKaydi: null == yanDalKaydi
          ? _value.yanDalKaydi
          : yanDalKaydi // ignore: cast_nullable_to_non_nullable
              as String,
      okuduguYil: null == okuduguYil
          ? _value.okuduguYil
          : okuduguYil // ignore: cast_nullable_to_non_nullable
              as String,
      cezaDurumu: null == cezaDurumu
          ? _value.cezaDurumu
          : cezaDurumu // ignore: cast_nullable_to_non_nullable
              as String,
      yeniKanunaGore: null == yeniKanunaGore
          ? _value.yeniKanunaGore
          : yeniKanunaGore // ignore: cast_nullable_to_non_nullable
              as String,
      kayitDondurma: null == kayitDondurma
          ? _value.kayitDondurma
          : kayitDondurma // ignore: cast_nullable_to_non_nullable
              as String,
      aktifDonemDersKayitSayisi: null == aktifDonemDersKayitSayisi
          ? _value.aktifDonemDersKayitSayisi
          : aktifDonemDersKayitSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      katkiOgrenimUcreti: null == katkiOgrenimUcreti
          ? _value.katkiOgrenimUcreti
          : katkiOgrenimUcreti // ignore: cast_nullable_to_non_nullable
              as String,
      tezSeminerSayisi: null == tezSeminerSayisi
          ? _value.tezSeminerSayisi
          : tezSeminerSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      degisimProgramiKs: null == degisimProgramiKs
          ? _value.degisimProgramiKs
          : degisimProgramiKs // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GenelBilgilerModelImpl implements _GenelBilgilerModel {
  const _$GenelBilgilerModelImpl(
      {@JsonKey(name: 'program_normal_azami_sure')
      required this.programNormalAzamiSure,
      @JsonKey(name: 'cap_kaydi') required this.capKaydi,
      @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
      required this.kayitTarihiOgrenciSinif,
      @JsonKey(name: 'yan_dal_kaydi') required this.yanDalKaydi,
      @JsonKey(name: 'okudugu_yil') required this.okuduguYil,
      @JsonKey(name: 'ceza_durumu') required this.cezaDurumu,
      @JsonKey(name: 'yeni_kanuna_gore') required this.yeniKanunaGore,
      @JsonKey(name: 'kayit_dondurma') required this.kayitDondurma,
      @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
      required this.aktifDonemDersKayitSayisi,
      @JsonKey(name: 'katki_ogrenim_ucreti') required this.katkiOgrenimUcreti,
      @JsonKey(name: 'tez_seminer_sayisi') required this.tezSeminerSayisi,
      @JsonKey(name: 'degisim_programi_ks') required this.degisimProgramiKs});

  factory _$GenelBilgilerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenelBilgilerModelImplFromJson(json);

  @override
  @JsonKey(name: 'program_normal_azami_sure')
  final String programNormalAzamiSure;
  @override
  @JsonKey(name: 'cap_kaydi')
  final String capKaydi;
  @override
  @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
  final String kayitTarihiOgrenciSinif;
  @override
  @JsonKey(name: 'yan_dal_kaydi')
  final String yanDalKaydi;
  @override
  @JsonKey(name: 'okudugu_yil')
  final String okuduguYil;
  @override
  @JsonKey(name: 'ceza_durumu')
  final String cezaDurumu;
  @override
  @JsonKey(name: 'yeni_kanuna_gore')
  final String yeniKanunaGore;
  @override
  @JsonKey(name: 'kayit_dondurma')
  final String kayitDondurma;
  @override
  @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
  final String aktifDonemDersKayitSayisi;
  @override
  @JsonKey(name: 'katki_ogrenim_ucreti')
  final String katkiOgrenimUcreti;
  @override
  @JsonKey(name: 'tez_seminer_sayisi')
  final String tezSeminerSayisi;
  @override
  @JsonKey(name: 'degisim_programi_ks')
  final String degisimProgramiKs;

  @override
  String toString() {
    return 'GenelBilgilerModel(programNormalAzamiSure: $programNormalAzamiSure, capKaydi: $capKaydi, kayitTarihiOgrenciSinif: $kayitTarihiOgrenciSinif, yanDalKaydi: $yanDalKaydi, okuduguYil: $okuduguYil, cezaDurumu: $cezaDurumu, yeniKanunaGore: $yeniKanunaGore, kayitDondurma: $kayitDondurma, aktifDonemDersKayitSayisi: $aktifDonemDersKayitSayisi, katkiOgrenimUcreti: $katkiOgrenimUcreti, tezSeminerSayisi: $tezSeminerSayisi, degisimProgramiKs: $degisimProgramiKs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenelBilgilerModelImpl &&
            (identical(other.programNormalAzamiSure, programNormalAzamiSure) ||
                other.programNormalAzamiSure == programNormalAzamiSure) &&
            (identical(other.capKaydi, capKaydi) ||
                other.capKaydi == capKaydi) &&
            (identical(
                    other.kayitTarihiOgrenciSinif, kayitTarihiOgrenciSinif) ||
                other.kayitTarihiOgrenciSinif == kayitTarihiOgrenciSinif) &&
            (identical(other.yanDalKaydi, yanDalKaydi) ||
                other.yanDalKaydi == yanDalKaydi) &&
            (identical(other.okuduguYil, okuduguYil) ||
                other.okuduguYil == okuduguYil) &&
            (identical(other.cezaDurumu, cezaDurumu) ||
                other.cezaDurumu == cezaDurumu) &&
            (identical(other.yeniKanunaGore, yeniKanunaGore) ||
                other.yeniKanunaGore == yeniKanunaGore) &&
            (identical(other.kayitDondurma, kayitDondurma) ||
                other.kayitDondurma == kayitDondurma) &&
            (identical(other.aktifDonemDersKayitSayisi,
                    aktifDonemDersKayitSayisi) ||
                other.aktifDonemDersKayitSayisi == aktifDonemDersKayitSayisi) &&
            (identical(other.katkiOgrenimUcreti, katkiOgrenimUcreti) ||
                other.katkiOgrenimUcreti == katkiOgrenimUcreti) &&
            (identical(other.tezSeminerSayisi, tezSeminerSayisi) ||
                other.tezSeminerSayisi == tezSeminerSayisi) &&
            (identical(other.degisimProgramiKs, degisimProgramiKs) ||
                other.degisimProgramiKs == degisimProgramiKs));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      programNormalAzamiSure,
      capKaydi,
      kayitTarihiOgrenciSinif,
      yanDalKaydi,
      okuduguYil,
      cezaDurumu,
      yeniKanunaGore,
      kayitDondurma,
      aktifDonemDersKayitSayisi,
      katkiOgrenimUcreti,
      tezSeminerSayisi,
      degisimProgramiKs);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GenelBilgilerModelImplCopyWith<_$GenelBilgilerModelImpl> get copyWith =>
      __$$GenelBilgilerModelImplCopyWithImpl<_$GenelBilgilerModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GenelBilgilerModelImplToJson(
      this,
    );
  }
}

abstract class _GenelBilgilerModel implements GenelBilgilerModel {
  const factory _GenelBilgilerModel(
      {@JsonKey(name: 'program_normal_azami_sure')
      required final String programNormalAzamiSure,
      @JsonKey(name: 'cap_kaydi') required final String capKaydi,
      @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
      required final String kayitTarihiOgrenciSinif,
      @JsonKey(name: 'yan_dal_kaydi') required final String yanDalKaydi,
      @JsonKey(name: 'okudugu_yil') required final String okuduguYil,
      @JsonKey(name: 'ceza_durumu') required final String cezaDurumu,
      @JsonKey(name: 'yeni_kanuna_gore') required final String yeniKanunaGore,
      @JsonKey(name: 'kayit_dondurma') required final String kayitDondurma,
      @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
      required final String aktifDonemDersKayitSayisi,
      @JsonKey(name: 'katki_ogrenim_ucreti')
      required final String katkiOgrenimUcreti,
      @JsonKey(name: 'tez_seminer_sayisi')
      required final String tezSeminerSayisi,
      @JsonKey(name: 'degisim_programi_ks')
      required final String degisimProgramiKs}) = _$GenelBilgilerModelImpl;

  factory _GenelBilgilerModel.fromJson(Map<String, dynamic> json) =
      _$GenelBilgilerModelImpl.fromJson;

  @override
  @JsonKey(name: 'program_normal_azami_sure')
  String get programNormalAzamiSure;
  @override
  @JsonKey(name: 'cap_kaydi')
  String get capKaydi;
  @override
  @JsonKey(name: 'kayit_tarihi_ogrenci_sinif')
  String get kayitTarihiOgrenciSinif;
  @override
  @JsonKey(name: 'yan_dal_kaydi')
  String get yanDalKaydi;
  @override
  @JsonKey(name: 'okudugu_yil')
  String get okuduguYil;
  @override
  @JsonKey(name: 'ceza_durumu')
  String get cezaDurumu;
  @override
  @JsonKey(name: 'yeni_kanuna_gore')
  String get yeniKanunaGore;
  @override
  @JsonKey(name: 'kayit_dondurma')
  String get kayitDondurma;
  @override
  @JsonKey(name: 'aktif_donem_ders_kayit_sayisi')
  String get aktifDonemDersKayitSayisi;
  @override
  @JsonKey(name: 'katki_ogrenim_ucreti')
  String get katkiOgrenimUcreti;
  @override
  @JsonKey(name: 'tez_seminer_sayisi')
  String get tezSeminerSayisi;
  @override
  @JsonKey(name: 'degisim_programi_ks')
  String get degisimProgramiKs;
  @override
  @JsonKey(ignore: true)
  _$$GenelBilgilerModelImplCopyWith<_$GenelBilgilerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EgitimBilgisiModel _$EgitimBilgisiModelFromJson(Map<String, dynamic> json) {
  return _EgitimBilgisiModel.fromJson(json);
}

/// @nodoc
mixin _$EgitimBilgisiModel {
// Actual column names from OBS HTML, normalized by _parse_grid():
// Seviye, Eğitim Tipi, Okul Adı, Baş.Tar., Bit.Tar.,
// Derece, Ort, Açıklama, Not Sistemi, Alanı, Diploma No
  @JsonKey(name: 'seviye')
  String get seviye => throw _privateConstructorUsedError;
  @JsonKey(name: 'egitim_tipi')
  String get egitimTipi => throw _privateConstructorUsedError;
  @JsonKey(name: 'okul_adi')
  String get okulAdi => throw _privateConstructorUsedError;
  @JsonKey(name: 'bas_tar')
  String get basTar => throw _privateConstructorUsedError;
  @JsonKey(name: 'bit_tar')
  String get bitTar => throw _privateConstructorUsedError;
  @JsonKey(name: 'derece')
  String get derece => throw _privateConstructorUsedError;
  @JsonKey(name: 'ort')
  String get ort => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;
  @JsonKey(name: 'not_sistemi')
  String get notSistemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'alani')
  String get alani => throw _privateConstructorUsedError;
  @JsonKey(name: 'diploma_no')
  String get diplomaNo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EgitimBilgisiModelCopyWith<EgitimBilgisiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EgitimBilgisiModelCopyWith<$Res> {
  factory $EgitimBilgisiModelCopyWith(
          EgitimBilgisiModel value, $Res Function(EgitimBilgisiModel) then) =
      _$EgitimBilgisiModelCopyWithImpl<$Res, EgitimBilgisiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'seviye') String seviye,
      @JsonKey(name: 'egitim_tipi') String egitimTipi,
      @JsonKey(name: 'okul_adi') String okulAdi,
      @JsonKey(name: 'bas_tar') String basTar,
      @JsonKey(name: 'bit_tar') String bitTar,
      @JsonKey(name: 'derece') String derece,
      @JsonKey(name: 'ort') String ort,
      @JsonKey(name: 'aciklama') String aciklama,
      @JsonKey(name: 'not_sistemi') String notSistemi,
      @JsonKey(name: 'alani') String alani,
      @JsonKey(name: 'diploma_no') String diplomaNo});
}

/// @nodoc
class _$EgitimBilgisiModelCopyWithImpl<$Res, $Val extends EgitimBilgisiModel>
    implements $EgitimBilgisiModelCopyWith<$Res> {
  _$EgitimBilgisiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? seviye = null,
    Object? egitimTipi = null,
    Object? okulAdi = null,
    Object? basTar = null,
    Object? bitTar = null,
    Object? derece = null,
    Object? ort = null,
    Object? aciklama = null,
    Object? notSistemi = null,
    Object? alani = null,
    Object? diplomaNo = null,
  }) {
    return _then(_value.copyWith(
      seviye: null == seviye
          ? _value.seviye
          : seviye // ignore: cast_nullable_to_non_nullable
              as String,
      egitimTipi: null == egitimTipi
          ? _value.egitimTipi
          : egitimTipi // ignore: cast_nullable_to_non_nullable
              as String,
      okulAdi: null == okulAdi
          ? _value.okulAdi
          : okulAdi // ignore: cast_nullable_to_non_nullable
              as String,
      basTar: null == basTar
          ? _value.basTar
          : basTar // ignore: cast_nullable_to_non_nullable
              as String,
      bitTar: null == bitTar
          ? _value.bitTar
          : bitTar // ignore: cast_nullable_to_non_nullable
              as String,
      derece: null == derece
          ? _value.derece
          : derece // ignore: cast_nullable_to_non_nullable
              as String,
      ort: null == ort
          ? _value.ort
          : ort // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
      notSistemi: null == notSistemi
          ? _value.notSistemi
          : notSistemi // ignore: cast_nullable_to_non_nullable
              as String,
      alani: null == alani
          ? _value.alani
          : alani // ignore: cast_nullable_to_non_nullable
              as String,
      diplomaNo: null == diplomaNo
          ? _value.diplomaNo
          : diplomaNo // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EgitimBilgisiModelImplCopyWith<$Res>
    implements $EgitimBilgisiModelCopyWith<$Res> {
  factory _$$EgitimBilgisiModelImplCopyWith(_$EgitimBilgisiModelImpl value,
          $Res Function(_$EgitimBilgisiModelImpl) then) =
      __$$EgitimBilgisiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'seviye') String seviye,
      @JsonKey(name: 'egitim_tipi') String egitimTipi,
      @JsonKey(name: 'okul_adi') String okulAdi,
      @JsonKey(name: 'bas_tar') String basTar,
      @JsonKey(name: 'bit_tar') String bitTar,
      @JsonKey(name: 'derece') String derece,
      @JsonKey(name: 'ort') String ort,
      @JsonKey(name: 'aciklama') String aciklama,
      @JsonKey(name: 'not_sistemi') String notSistemi,
      @JsonKey(name: 'alani') String alani,
      @JsonKey(name: 'diploma_no') String diplomaNo});
}

/// @nodoc
class __$$EgitimBilgisiModelImplCopyWithImpl<$Res>
    extends _$EgitimBilgisiModelCopyWithImpl<$Res, _$EgitimBilgisiModelImpl>
    implements _$$EgitimBilgisiModelImplCopyWith<$Res> {
  __$$EgitimBilgisiModelImplCopyWithImpl(_$EgitimBilgisiModelImpl _value,
      $Res Function(_$EgitimBilgisiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? seviye = null,
    Object? egitimTipi = null,
    Object? okulAdi = null,
    Object? basTar = null,
    Object? bitTar = null,
    Object? derece = null,
    Object? ort = null,
    Object? aciklama = null,
    Object? notSistemi = null,
    Object? alani = null,
    Object? diplomaNo = null,
  }) {
    return _then(_$EgitimBilgisiModelImpl(
      seviye: null == seviye
          ? _value.seviye
          : seviye // ignore: cast_nullable_to_non_nullable
              as String,
      egitimTipi: null == egitimTipi
          ? _value.egitimTipi
          : egitimTipi // ignore: cast_nullable_to_non_nullable
              as String,
      okulAdi: null == okulAdi
          ? _value.okulAdi
          : okulAdi // ignore: cast_nullable_to_non_nullable
              as String,
      basTar: null == basTar
          ? _value.basTar
          : basTar // ignore: cast_nullable_to_non_nullable
              as String,
      bitTar: null == bitTar
          ? _value.bitTar
          : bitTar // ignore: cast_nullable_to_non_nullable
              as String,
      derece: null == derece
          ? _value.derece
          : derece // ignore: cast_nullable_to_non_nullable
              as String,
      ort: null == ort
          ? _value.ort
          : ort // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
      notSistemi: null == notSistemi
          ? _value.notSistemi
          : notSistemi // ignore: cast_nullable_to_non_nullable
              as String,
      alani: null == alani
          ? _value.alani
          : alani // ignore: cast_nullable_to_non_nullable
              as String,
      diplomaNo: null == diplomaNo
          ? _value.diplomaNo
          : diplomaNo // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EgitimBilgisiModelImpl implements _EgitimBilgisiModel {
  const _$EgitimBilgisiModelImpl(
      {@JsonKey(name: 'seviye') this.seviye = '',
      @JsonKey(name: 'egitim_tipi') this.egitimTipi = '',
      @JsonKey(name: 'okul_adi') this.okulAdi = '',
      @JsonKey(name: 'bas_tar') this.basTar = '',
      @JsonKey(name: 'bit_tar') this.bitTar = '',
      @JsonKey(name: 'derece') this.derece = '',
      @JsonKey(name: 'ort') this.ort = '',
      @JsonKey(name: 'aciklama') this.aciklama = '',
      @JsonKey(name: 'not_sistemi') this.notSistemi = '',
      @JsonKey(name: 'alani') this.alani = '',
      @JsonKey(name: 'diploma_no') this.diplomaNo = ''});

  factory _$EgitimBilgisiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EgitimBilgisiModelImplFromJson(json);

// Actual column names from OBS HTML, normalized by _parse_grid():
// Seviye, Eğitim Tipi, Okul Adı, Baş.Tar., Bit.Tar.,
// Derece, Ort, Açıklama, Not Sistemi, Alanı, Diploma No
  @override
  @JsonKey(name: 'seviye')
  final String seviye;
  @override
  @JsonKey(name: 'egitim_tipi')
  final String egitimTipi;
  @override
  @JsonKey(name: 'okul_adi')
  final String okulAdi;
  @override
  @JsonKey(name: 'bas_tar')
  final String basTar;
  @override
  @JsonKey(name: 'bit_tar')
  final String bitTar;
  @override
  @JsonKey(name: 'derece')
  final String derece;
  @override
  @JsonKey(name: 'ort')
  final String ort;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;
  @override
  @JsonKey(name: 'not_sistemi')
  final String notSistemi;
  @override
  @JsonKey(name: 'alani')
  final String alani;
  @override
  @JsonKey(name: 'diploma_no')
  final String diplomaNo;

  @override
  String toString() {
    return 'EgitimBilgisiModel(seviye: $seviye, egitimTipi: $egitimTipi, okulAdi: $okulAdi, basTar: $basTar, bitTar: $bitTar, derece: $derece, ort: $ort, aciklama: $aciklama, notSistemi: $notSistemi, alani: $alani, diplomaNo: $diplomaNo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EgitimBilgisiModelImpl &&
            (identical(other.seviye, seviye) || other.seviye == seviye) &&
            (identical(other.egitimTipi, egitimTipi) ||
                other.egitimTipi == egitimTipi) &&
            (identical(other.okulAdi, okulAdi) || other.okulAdi == okulAdi) &&
            (identical(other.basTar, basTar) || other.basTar == basTar) &&
            (identical(other.bitTar, bitTar) || other.bitTar == bitTar) &&
            (identical(other.derece, derece) || other.derece == derece) &&
            (identical(other.ort, ort) || other.ort == ort) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama) &&
            (identical(other.notSistemi, notSistemi) ||
                other.notSistemi == notSistemi) &&
            (identical(other.alani, alani) || other.alani == alani) &&
            (identical(other.diplomaNo, diplomaNo) ||
                other.diplomaNo == diplomaNo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, seviye, egitimTipi, okulAdi,
      basTar, bitTar, derece, ort, aciklama, notSistemi, alani, diplomaNo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EgitimBilgisiModelImplCopyWith<_$EgitimBilgisiModelImpl> get copyWith =>
      __$$EgitimBilgisiModelImplCopyWithImpl<_$EgitimBilgisiModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EgitimBilgisiModelImplToJson(
      this,
    );
  }
}

abstract class _EgitimBilgisiModel implements EgitimBilgisiModel {
  const factory _EgitimBilgisiModel(
          {@JsonKey(name: 'seviye') final String seviye,
          @JsonKey(name: 'egitim_tipi') final String egitimTipi,
          @JsonKey(name: 'okul_adi') final String okulAdi,
          @JsonKey(name: 'bas_tar') final String basTar,
          @JsonKey(name: 'bit_tar') final String bitTar,
          @JsonKey(name: 'derece') final String derece,
          @JsonKey(name: 'ort') final String ort,
          @JsonKey(name: 'aciklama') final String aciklama,
          @JsonKey(name: 'not_sistemi') final String notSistemi,
          @JsonKey(name: 'alani') final String alani,
          @JsonKey(name: 'diploma_no') final String diplomaNo}) =
      _$EgitimBilgisiModelImpl;

  factory _EgitimBilgisiModel.fromJson(Map<String, dynamic> json) =
      _$EgitimBilgisiModelImpl.fromJson;

  @override // Actual column names from OBS HTML, normalized by _parse_grid():
// Seviye, Eğitim Tipi, Okul Adı, Baş.Tar., Bit.Tar.,
// Derece, Ort, Açıklama, Not Sistemi, Alanı, Diploma No
  @JsonKey(name: 'seviye')
  String get seviye;
  @override
  @JsonKey(name: 'egitim_tipi')
  String get egitimTipi;
  @override
  @JsonKey(name: 'okul_adi')
  String get okulAdi;
  @override
  @JsonKey(name: 'bas_tar')
  String get basTar;
  @override
  @JsonKey(name: 'bit_tar')
  String get bitTar;
  @override
  @JsonKey(name: 'derece')
  String get derece;
  @override
  @JsonKey(name: 'ort')
  String get ort;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(name: 'not_sistemi')
  String get notSistemi;
  @override
  @JsonKey(name: 'alani')
  String get alani;
  @override
  @JsonKey(name: 'diploma_no')
  String get diplomaNo;
  @override
  @JsonKey(ignore: true)
  _$$EgitimBilgisiModelImplCopyWith<_$EgitimBilgisiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CezaBilgisiModel _$CezaBilgisiModelFromJson(Map<String, dynamic> json) {
  return _CezaBilgisiModel.fromJson(json);
}

/// @nodoc
mixin _$CezaBilgisiModel {
  @JsonKey(name: 'ceza_nedeni')
  String get cezaNedeni => throw _privateConstructorUsedError;
  @JsonKey(name: 'karar_sayisi')
  String get kararSayisi => throw _privateConstructorUsedError;
  @JsonKey(name: 'karar_tarihi')
  String get kararTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'verilen_ceza')
  String get verilenCeza => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;
  @JsonKey(name: 'affedilme_nedeni')
  String get affedilmeNedeni => throw _privateConstructorUsedError;
  @JsonKey(name: 'affedilme_tarihi')
  String get affedilmeTarihi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CezaBilgisiModelCopyWith<CezaBilgisiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CezaBilgisiModelCopyWith<$Res> {
  factory $CezaBilgisiModelCopyWith(
          CezaBilgisiModel value, $Res Function(CezaBilgisiModel) then) =
      _$CezaBilgisiModelCopyWithImpl<$Res, CezaBilgisiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ceza_nedeni') String cezaNedeni,
      @JsonKey(name: 'karar_sayisi') String kararSayisi,
      @JsonKey(name: 'karar_tarihi') String kararTarihi,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'verilen_ceza') String verilenCeza,
      @JsonKey(name: 'aciklama') String aciklama,
      @JsonKey(name: 'affedilme_nedeni') String affedilmeNedeni,
      @JsonKey(name: 'affedilme_tarihi') String affedilmeTarihi});
}

/// @nodoc
class _$CezaBilgisiModelCopyWithImpl<$Res, $Val extends CezaBilgisiModel>
    implements $CezaBilgisiModelCopyWith<$Res> {
  _$CezaBilgisiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cezaNedeni = null,
    Object? kararSayisi = null,
    Object? kararTarihi = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? verilenCeza = null,
    Object? aciklama = null,
    Object? affedilmeNedeni = null,
    Object? affedilmeTarihi = null,
  }) {
    return _then(_value.copyWith(
      cezaNedeni: null == cezaNedeni
          ? _value.cezaNedeni
          : cezaNedeni // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayisi: null == kararSayisi
          ? _value.kararSayisi
          : kararSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      kararTarihi: null == kararTarihi
          ? _value.kararTarihi
          : kararTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      verilenCeza: null == verilenCeza
          ? _value.verilenCeza
          : verilenCeza // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
      affedilmeNedeni: null == affedilmeNedeni
          ? _value.affedilmeNedeni
          : affedilmeNedeni // ignore: cast_nullable_to_non_nullable
              as String,
      affedilmeTarihi: null == affedilmeTarihi
          ? _value.affedilmeTarihi
          : affedilmeTarihi // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CezaBilgisiModelImplCopyWith<$Res>
    implements $CezaBilgisiModelCopyWith<$Res> {
  factory _$$CezaBilgisiModelImplCopyWith(_$CezaBilgisiModelImpl value,
          $Res Function(_$CezaBilgisiModelImpl) then) =
      __$$CezaBilgisiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ceza_nedeni') String cezaNedeni,
      @JsonKey(name: 'karar_sayisi') String kararSayisi,
      @JsonKey(name: 'karar_tarihi') String kararTarihi,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'verilen_ceza') String verilenCeza,
      @JsonKey(name: 'aciklama') String aciklama,
      @JsonKey(name: 'affedilme_nedeni') String affedilmeNedeni,
      @JsonKey(name: 'affedilme_tarihi') String affedilmeTarihi});
}

/// @nodoc
class __$$CezaBilgisiModelImplCopyWithImpl<$Res>
    extends _$CezaBilgisiModelCopyWithImpl<$Res, _$CezaBilgisiModelImpl>
    implements _$$CezaBilgisiModelImplCopyWith<$Res> {
  __$$CezaBilgisiModelImplCopyWithImpl(_$CezaBilgisiModelImpl _value,
      $Res Function(_$CezaBilgisiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cezaNedeni = null,
    Object? kararSayisi = null,
    Object? kararTarihi = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? verilenCeza = null,
    Object? aciklama = null,
    Object? affedilmeNedeni = null,
    Object? affedilmeTarihi = null,
  }) {
    return _then(_$CezaBilgisiModelImpl(
      cezaNedeni: null == cezaNedeni
          ? _value.cezaNedeni
          : cezaNedeni // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayisi: null == kararSayisi
          ? _value.kararSayisi
          : kararSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      kararTarihi: null == kararTarihi
          ? _value.kararTarihi
          : kararTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      verilenCeza: null == verilenCeza
          ? _value.verilenCeza
          : verilenCeza // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
      affedilmeNedeni: null == affedilmeNedeni
          ? _value.affedilmeNedeni
          : affedilmeNedeni // ignore: cast_nullable_to_non_nullable
              as String,
      affedilmeTarihi: null == affedilmeTarihi
          ? _value.affedilmeTarihi
          : affedilmeTarihi // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CezaBilgisiModelImpl implements _CezaBilgisiModel {
  const _$CezaBilgisiModelImpl(
      {@JsonKey(name: 'ceza_nedeni') this.cezaNedeni = '',
      @JsonKey(name: 'karar_sayisi') this.kararSayisi = '',
      @JsonKey(name: 'karar_tarihi') this.kararTarihi = '',
      @JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'verilen_ceza') this.verilenCeza = '',
      @JsonKey(name: 'aciklama') this.aciklama = '',
      @JsonKey(name: 'affedilme_nedeni') this.affedilmeNedeni = '',
      @JsonKey(name: 'affedilme_tarihi') this.affedilmeTarihi = ''});

  factory _$CezaBilgisiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CezaBilgisiModelImplFromJson(json);

  @override
  @JsonKey(name: 'ceza_nedeni')
  final String cezaNedeni;
  @override
  @JsonKey(name: 'karar_sayisi')
  final String kararSayisi;
  @override
  @JsonKey(name: 'karar_tarihi')
  final String kararTarihi;
  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'verilen_ceza')
  final String verilenCeza;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;
  @override
  @JsonKey(name: 'affedilme_nedeni')
  final String affedilmeNedeni;
  @override
  @JsonKey(name: 'affedilme_tarihi')
  final String affedilmeTarihi;

  @override
  String toString() {
    return 'CezaBilgisiModel(cezaNedeni: $cezaNedeni, kararSayisi: $kararSayisi, kararTarihi: $kararTarihi, ogretimYili: $ogretimYili, donemi: $donemi, verilenCeza: $verilenCeza, aciklama: $aciklama, affedilmeNedeni: $affedilmeNedeni, affedilmeTarihi: $affedilmeTarihi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CezaBilgisiModelImpl &&
            (identical(other.cezaNedeni, cezaNedeni) ||
                other.cezaNedeni == cezaNedeni) &&
            (identical(other.kararSayisi, kararSayisi) ||
                other.kararSayisi == kararSayisi) &&
            (identical(other.kararTarihi, kararTarihi) ||
                other.kararTarihi == kararTarihi) &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.verilenCeza, verilenCeza) ||
                other.verilenCeza == verilenCeza) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama) &&
            (identical(other.affedilmeNedeni, affedilmeNedeni) ||
                other.affedilmeNedeni == affedilmeNedeni) &&
            (identical(other.affedilmeTarihi, affedilmeTarihi) ||
                other.affedilmeTarihi == affedilmeTarihi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      cezaNedeni,
      kararSayisi,
      kararTarihi,
      ogretimYili,
      donemi,
      verilenCeza,
      aciklama,
      affedilmeNedeni,
      affedilmeTarihi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CezaBilgisiModelImplCopyWith<_$CezaBilgisiModelImpl> get copyWith =>
      __$$CezaBilgisiModelImplCopyWithImpl<_$CezaBilgisiModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CezaBilgisiModelImplToJson(
      this,
    );
  }
}

abstract class _CezaBilgisiModel implements CezaBilgisiModel {
  const factory _CezaBilgisiModel(
          {@JsonKey(name: 'ceza_nedeni') final String cezaNedeni,
          @JsonKey(name: 'karar_sayisi') final String kararSayisi,
          @JsonKey(name: 'karar_tarihi') final String kararTarihi,
          @JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'verilen_ceza') final String verilenCeza,
          @JsonKey(name: 'aciklama') final String aciklama,
          @JsonKey(name: 'affedilme_nedeni') final String affedilmeNedeni,
          @JsonKey(name: 'affedilme_tarihi') final String affedilmeTarihi}) =
      _$CezaBilgisiModelImpl;

  factory _CezaBilgisiModel.fromJson(Map<String, dynamic> json) =
      _$CezaBilgisiModelImpl.fromJson;

  @override
  @JsonKey(name: 'ceza_nedeni')
  String get cezaNedeni;
  @override
  @JsonKey(name: 'karar_sayisi')
  String get kararSayisi;
  @override
  @JsonKey(name: 'karar_tarihi')
  String get kararTarihi;
  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'verilen_ceza')
  String get verilenCeza;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(name: 'affedilme_nedeni')
  String get affedilmeNedeni;
  @override
  @JsonKey(name: 'affedilme_tarihi')
  String get affedilmeTarihi;
  @override
  @JsonKey(ignore: true)
  _$$CezaBilgisiModelImplCopyWith<_$CezaBilgisiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HazirlikDurumuModel _$HazirlikDurumuModelFromJson(Map<String, dynamic> json) {
  return _HazirlikDurumuModel.fromJson(json);
}

/// @nodoc
mixin _$HazirlikDurumuModel {
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'dil')
  String get dil => throw _privateConstructorUsedError;
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'not1')
  String get not1 => throw _privateConstructorUsedError;
  @JsonKey(name: 'not2')
  String get not2 => throw _privateConstructorUsedError;
  @JsonKey(name: 'durum')
  String get durum => throw _privateConstructorUsedError;
  @JsonKey(name: 'seviye')
  String get seviye => throw _privateConstructorUsedError;
  @JsonKey(name: 'kur')
  String get kur => throw _privateConstructorUsedError;
  @JsonKey(name: 'harf_kodu')
  String get harfKodu => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HazirlikDurumuModelCopyWith<HazirlikDurumuModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HazirlikDurumuModelCopyWith<$Res> {
  factory $HazirlikDurumuModelCopyWith(
          HazirlikDurumuModel value, $Res Function(HazirlikDurumuModel) then) =
      _$HazirlikDurumuModelCopyWithImpl<$Res, HazirlikDurumuModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'dil') String dil,
      @JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'not1') String not1,
      @JsonKey(name: 'not2') String not2,
      @JsonKey(name: 'durum') String durum,
      @JsonKey(name: 'seviye') String seviye,
      @JsonKey(name: 'kur') String kur,
      @JsonKey(name: 'harf_kodu') String harfKodu});
}

/// @nodoc
class _$HazirlikDurumuModelCopyWithImpl<$Res, $Val extends HazirlikDurumuModel>
    implements $HazirlikDurumuModelCopyWith<$Res> {
  _$HazirlikDurumuModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? dil = null,
    Object? sinavTarihi = null,
    Object? not1 = null,
    Object? not2 = null,
    Object? durum = null,
    Object? seviye = null,
    Object? kur = null,
    Object? harfKodu = null,
  }) {
    return _then(_value.copyWith(
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      dil: null == dil
          ? _value.dil
          : dil // ignore: cast_nullable_to_non_nullable
              as String,
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      not1: null == not1
          ? _value.not1
          : not1 // ignore: cast_nullable_to_non_nullable
              as String,
      not2: null == not2
          ? _value.not2
          : not2 // ignore: cast_nullable_to_non_nullable
              as String,
      durum: null == durum
          ? _value.durum
          : durum // ignore: cast_nullable_to_non_nullable
              as String,
      seviye: null == seviye
          ? _value.seviye
          : seviye // ignore: cast_nullable_to_non_nullable
              as String,
      kur: null == kur
          ? _value.kur
          : kur // ignore: cast_nullable_to_non_nullable
              as String,
      harfKodu: null == harfKodu
          ? _value.harfKodu
          : harfKodu // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HazirlikDurumuModelImplCopyWith<$Res>
    implements $HazirlikDurumuModelCopyWith<$Res> {
  factory _$$HazirlikDurumuModelImplCopyWith(_$HazirlikDurumuModelImpl value,
          $Res Function(_$HazirlikDurumuModelImpl) then) =
      __$$HazirlikDurumuModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'dil') String dil,
      @JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'not1') String not1,
      @JsonKey(name: 'not2') String not2,
      @JsonKey(name: 'durum') String durum,
      @JsonKey(name: 'seviye') String seviye,
      @JsonKey(name: 'kur') String kur,
      @JsonKey(name: 'harf_kodu') String harfKodu});
}

/// @nodoc
class __$$HazirlikDurumuModelImplCopyWithImpl<$Res>
    extends _$HazirlikDurumuModelCopyWithImpl<$Res, _$HazirlikDurumuModelImpl>
    implements _$$HazirlikDurumuModelImplCopyWith<$Res> {
  __$$HazirlikDurumuModelImplCopyWithImpl(_$HazirlikDurumuModelImpl _value,
      $Res Function(_$HazirlikDurumuModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? dil = null,
    Object? sinavTarihi = null,
    Object? not1 = null,
    Object? not2 = null,
    Object? durum = null,
    Object? seviye = null,
    Object? kur = null,
    Object? harfKodu = null,
  }) {
    return _then(_$HazirlikDurumuModelImpl(
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      dil: null == dil
          ? _value.dil
          : dil // ignore: cast_nullable_to_non_nullable
              as String,
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      not1: null == not1
          ? _value.not1
          : not1 // ignore: cast_nullable_to_non_nullable
              as String,
      not2: null == not2
          ? _value.not2
          : not2 // ignore: cast_nullable_to_non_nullable
              as String,
      durum: null == durum
          ? _value.durum
          : durum // ignore: cast_nullable_to_non_nullable
              as String,
      seviye: null == seviye
          ? _value.seviye
          : seviye // ignore: cast_nullable_to_non_nullable
              as String,
      kur: null == kur
          ? _value.kur
          : kur // ignore: cast_nullable_to_non_nullable
              as String,
      harfKodu: null == harfKodu
          ? _value.harfKodu
          : harfKodu // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HazirlikDurumuModelImpl implements _HazirlikDurumuModel {
  const _$HazirlikDurumuModelImpl(
      {@JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'dil') this.dil = '',
      @JsonKey(name: 'sinav_tarihi') this.sinavTarihi = '',
      @JsonKey(name: 'not1') this.not1 = '',
      @JsonKey(name: 'not2') this.not2 = '',
      @JsonKey(name: 'durum') this.durum = '',
      @JsonKey(name: 'seviye') this.seviye = '',
      @JsonKey(name: 'kur') this.kur = '',
      @JsonKey(name: 'harf_kodu') this.harfKodu = ''});

  factory _$HazirlikDurumuModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HazirlikDurumuModelImplFromJson(json);

  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'dil')
  final String dil;
  @override
  @JsonKey(name: 'sinav_tarihi')
  final String sinavTarihi;
  @override
  @JsonKey(name: 'not1')
  final String not1;
  @override
  @JsonKey(name: 'not2')
  final String not2;
  @override
  @JsonKey(name: 'durum')
  final String durum;
  @override
  @JsonKey(name: 'seviye')
  final String seviye;
  @override
  @JsonKey(name: 'kur')
  final String kur;
  @override
  @JsonKey(name: 'harf_kodu')
  final String harfKodu;

  @override
  String toString() {
    return 'HazirlikDurumuModel(ogretimYili: $ogretimYili, donemi: $donemi, dil: $dil, sinavTarihi: $sinavTarihi, not1: $not1, not2: $not2, durum: $durum, seviye: $seviye, kur: $kur, harfKodu: $harfKodu)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HazirlikDurumuModelImpl &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.dil, dil) || other.dil == dil) &&
            (identical(other.sinavTarihi, sinavTarihi) ||
                other.sinavTarihi == sinavTarihi) &&
            (identical(other.not1, not1) || other.not1 == not1) &&
            (identical(other.not2, not2) || other.not2 == not2) &&
            (identical(other.durum, durum) || other.durum == durum) &&
            (identical(other.seviye, seviye) || other.seviye == seviye) &&
            (identical(other.kur, kur) || other.kur == kur) &&
            (identical(other.harfKodu, harfKodu) ||
                other.harfKodu == harfKodu));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, ogretimYili, donemi, dil,
      sinavTarihi, not1, not2, durum, seviye, kur, harfKodu);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HazirlikDurumuModelImplCopyWith<_$HazirlikDurumuModelImpl> get copyWith =>
      __$$HazirlikDurumuModelImplCopyWithImpl<_$HazirlikDurumuModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HazirlikDurumuModelImplToJson(
      this,
    );
  }
}

abstract class _HazirlikDurumuModel implements HazirlikDurumuModel {
  const factory _HazirlikDurumuModel(
          {@JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'dil') final String dil,
          @JsonKey(name: 'sinav_tarihi') final String sinavTarihi,
          @JsonKey(name: 'not1') final String not1,
          @JsonKey(name: 'not2') final String not2,
          @JsonKey(name: 'durum') final String durum,
          @JsonKey(name: 'seviye') final String seviye,
          @JsonKey(name: 'kur') final String kur,
          @JsonKey(name: 'harf_kodu') final String harfKodu}) =
      _$HazirlikDurumuModelImpl;

  factory _HazirlikDurumuModel.fromJson(Map<String, dynamic> json) =
      _$HazirlikDurumuModelImpl.fromJson;

  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'dil')
  String get dil;
  @override
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi;
  @override
  @JsonKey(name: 'not1')
  String get not1;
  @override
  @JsonKey(name: 'not2')
  String get not2;
  @override
  @JsonKey(name: 'durum')
  String get durum;
  @override
  @JsonKey(name: 'seviye')
  String get seviye;
  @override
  @JsonKey(name: 'kur')
  String get kur;
  @override
  @JsonKey(name: 'harf_kodu')
  String get harfKodu;
  @override
  @JsonKey(ignore: true)
  _$$HazirlikDurumuModelImplCopyWith<_$HazirlikDurumuModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BursVeBelgeModel _$BursVeBelgeModelFromJson(Map<String, dynamic> json) {
  return _BursVeBelgeModel.fromJson(json);
}

/// @nodoc
mixin _$BursVeBelgeModel {
  @JsonKey(name: 'burs_turu_belge_turu')
  String get bursTuruBelgeTuru => throw _privateConstructorUsedError;
  @JsonKey(name: 'bursu_veren_belge_turu')
  String get bursuVerenBelgeTuru => throw _privateConstructorUsedError;
  @JsonKey(name: 'baslangic_tarihi')
  String get baslangicTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'bitis_tarihi')
  String get bitisTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'sure_ay')
  String get sureAy => throw _privateConstructorUsedError;
  @JsonKey(name: 'miktar')
  String get miktar => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BursVeBelgeModelCopyWith<BursVeBelgeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BursVeBelgeModelCopyWith<$Res> {
  factory $BursVeBelgeModelCopyWith(
          BursVeBelgeModel value, $Res Function(BursVeBelgeModel) then) =
      _$BursVeBelgeModelCopyWithImpl<$Res, BursVeBelgeModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'burs_turu_belge_turu') String bursTuruBelgeTuru,
      @JsonKey(name: 'bursu_veren_belge_turu') String bursuVerenBelgeTuru,
      @JsonKey(name: 'baslangic_tarihi') String baslangicTarihi,
      @JsonKey(name: 'bitis_tarihi') String bitisTarihi,
      @JsonKey(name: 'sure_ay') String sureAy,
      @JsonKey(name: 'miktar') String miktar,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$BursVeBelgeModelCopyWithImpl<$Res, $Val extends BursVeBelgeModel>
    implements $BursVeBelgeModelCopyWith<$Res> {
  _$BursVeBelgeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bursTuruBelgeTuru = null,
    Object? bursuVerenBelgeTuru = null,
    Object? baslangicTarihi = null,
    Object? bitisTarihi = null,
    Object? sureAy = null,
    Object? miktar = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      bursTuruBelgeTuru: null == bursTuruBelgeTuru
          ? _value.bursTuruBelgeTuru
          : bursTuruBelgeTuru // ignore: cast_nullable_to_non_nullable
              as String,
      bursuVerenBelgeTuru: null == bursuVerenBelgeTuru
          ? _value.bursuVerenBelgeTuru
          : bursuVerenBelgeTuru // ignore: cast_nullable_to_non_nullable
              as String,
      baslangicTarihi: null == baslangicTarihi
          ? _value.baslangicTarihi
          : baslangicTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      bitisTarihi: null == bitisTarihi
          ? _value.bitisTarihi
          : bitisTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      sureAy: null == sureAy
          ? _value.sureAy
          : sureAy // ignore: cast_nullable_to_non_nullable
              as String,
      miktar: null == miktar
          ? _value.miktar
          : miktar // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BursVeBelgeModelImplCopyWith<$Res>
    implements $BursVeBelgeModelCopyWith<$Res> {
  factory _$$BursVeBelgeModelImplCopyWith(_$BursVeBelgeModelImpl value,
          $Res Function(_$BursVeBelgeModelImpl) then) =
      __$$BursVeBelgeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'burs_turu_belge_turu') String bursTuruBelgeTuru,
      @JsonKey(name: 'bursu_veren_belge_turu') String bursuVerenBelgeTuru,
      @JsonKey(name: 'baslangic_tarihi') String baslangicTarihi,
      @JsonKey(name: 'bitis_tarihi') String bitisTarihi,
      @JsonKey(name: 'sure_ay') String sureAy,
      @JsonKey(name: 'miktar') String miktar,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$BursVeBelgeModelImplCopyWithImpl<$Res>
    extends _$BursVeBelgeModelCopyWithImpl<$Res, _$BursVeBelgeModelImpl>
    implements _$$BursVeBelgeModelImplCopyWith<$Res> {
  __$$BursVeBelgeModelImplCopyWithImpl(_$BursVeBelgeModelImpl _value,
      $Res Function(_$BursVeBelgeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bursTuruBelgeTuru = null,
    Object? bursuVerenBelgeTuru = null,
    Object? baslangicTarihi = null,
    Object? bitisTarihi = null,
    Object? sureAy = null,
    Object? miktar = null,
    Object? aciklama = null,
  }) {
    return _then(_$BursVeBelgeModelImpl(
      bursTuruBelgeTuru: null == bursTuruBelgeTuru
          ? _value.bursTuruBelgeTuru
          : bursTuruBelgeTuru // ignore: cast_nullable_to_non_nullable
              as String,
      bursuVerenBelgeTuru: null == bursuVerenBelgeTuru
          ? _value.bursuVerenBelgeTuru
          : bursuVerenBelgeTuru // ignore: cast_nullable_to_non_nullable
              as String,
      baslangicTarihi: null == baslangicTarihi
          ? _value.baslangicTarihi
          : baslangicTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      bitisTarihi: null == bitisTarihi
          ? _value.bitisTarihi
          : bitisTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      sureAy: null == sureAy
          ? _value.sureAy
          : sureAy // ignore: cast_nullable_to_non_nullable
              as String,
      miktar: null == miktar
          ? _value.miktar
          : miktar // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BursVeBelgeModelImpl implements _BursVeBelgeModel {
  const _$BursVeBelgeModelImpl(
      {@JsonKey(name: 'burs_turu_belge_turu') this.bursTuruBelgeTuru = '',
      @JsonKey(name: 'bursu_veren_belge_turu') this.bursuVerenBelgeTuru = '',
      @JsonKey(name: 'baslangic_tarihi') this.baslangicTarihi = '',
      @JsonKey(name: 'bitis_tarihi') this.bitisTarihi = '',
      @JsonKey(name: 'sure_ay') this.sureAy = '',
      @JsonKey(name: 'miktar') this.miktar = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$BursVeBelgeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BursVeBelgeModelImplFromJson(json);

  @override
  @JsonKey(name: 'burs_turu_belge_turu')
  final String bursTuruBelgeTuru;
  @override
  @JsonKey(name: 'bursu_veren_belge_turu')
  final String bursuVerenBelgeTuru;
  @override
  @JsonKey(name: 'baslangic_tarihi')
  final String baslangicTarihi;
  @override
  @JsonKey(name: 'bitis_tarihi')
  final String bitisTarihi;
  @override
  @JsonKey(name: 'sure_ay')
  final String sureAy;
  @override
  @JsonKey(name: 'miktar')
  final String miktar;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'BursVeBelgeModel(bursTuruBelgeTuru: $bursTuruBelgeTuru, bursuVerenBelgeTuru: $bursuVerenBelgeTuru, baslangicTarihi: $baslangicTarihi, bitisTarihi: $bitisTarihi, sureAy: $sureAy, miktar: $miktar, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BursVeBelgeModelImpl &&
            (identical(other.bursTuruBelgeTuru, bursTuruBelgeTuru) ||
                other.bursTuruBelgeTuru == bursTuruBelgeTuru) &&
            (identical(other.bursuVerenBelgeTuru, bursuVerenBelgeTuru) ||
                other.bursuVerenBelgeTuru == bursuVerenBelgeTuru) &&
            (identical(other.baslangicTarihi, baslangicTarihi) ||
                other.baslangicTarihi == baslangicTarihi) &&
            (identical(other.bitisTarihi, bitisTarihi) ||
                other.bitisTarihi == bitisTarihi) &&
            (identical(other.sureAy, sureAy) || other.sureAy == sureAy) &&
            (identical(other.miktar, miktar) || other.miktar == miktar) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      bursTuruBelgeTuru,
      bursuVerenBelgeTuru,
      baslangicTarihi,
      bitisTarihi,
      sureAy,
      miktar,
      aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BursVeBelgeModelImplCopyWith<_$BursVeBelgeModelImpl> get copyWith =>
      __$$BursVeBelgeModelImplCopyWithImpl<_$BursVeBelgeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BursVeBelgeModelImplToJson(
      this,
    );
  }
}

abstract class _BursVeBelgeModel implements BursVeBelgeModel {
  const factory _BursVeBelgeModel(
      {@JsonKey(name: 'burs_turu_belge_turu') final String bursTuruBelgeTuru,
      @JsonKey(name: 'bursu_veren_belge_turu') final String bursuVerenBelgeTuru,
      @JsonKey(name: 'baslangic_tarihi') final String baslangicTarihi,
      @JsonKey(name: 'bitis_tarihi') final String bitisTarihi,
      @JsonKey(name: 'sure_ay') final String sureAy,
      @JsonKey(name: 'miktar') final String miktar,
      @JsonKey(name: 'aciklama')
      final String aciklama}) = _$BursVeBelgeModelImpl;

  factory _BursVeBelgeModel.fromJson(Map<String, dynamic> json) =
      _$BursVeBelgeModelImpl.fromJson;

  @override
  @JsonKey(name: 'burs_turu_belge_turu')
  String get bursTuruBelgeTuru;
  @override
  @JsonKey(name: 'bursu_veren_belge_turu')
  String get bursuVerenBelgeTuru;
  @override
  @JsonKey(name: 'baslangic_tarihi')
  String get baslangicTarihi;
  @override
  @JsonKey(name: 'bitis_tarihi')
  String get bitisTarihi;
  @override
  @JsonKey(name: 'sure_ay')
  String get sureAy;
  @override
  @JsonKey(name: 'miktar')
  String get miktar;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$BursVeBelgeModelImplCopyWith<_$BursVeBelgeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

KulupToplulukEtkModel _$KulupToplulukEtkModelFromJson(
    Map<String, dynamic> json) {
  return _KulupToplulukEtkModel.fromJson(json);
}

/// @nodoc
mixin _$KulupToplulukEtkModel {
  @JsonKey(name: 'kulup_adi')
  String get kulupAdi => throw _privateConstructorUsedError;
  @JsonKey(name: 'uye_tarihi')
  String get uyeTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'ayrilma_tarihi')
  String get ayrilmaTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'gorev')
  String get gorev => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KulupToplulukEtkModelCopyWith<KulupToplulukEtkModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KulupToplulukEtkModelCopyWith<$Res> {
  factory $KulupToplulukEtkModelCopyWith(KulupToplulukEtkModel value,
          $Res Function(KulupToplulukEtkModel) then) =
      _$KulupToplulukEtkModelCopyWithImpl<$Res, KulupToplulukEtkModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'kulup_adi') String kulupAdi,
      @JsonKey(name: 'uye_tarihi') String uyeTarihi,
      @JsonKey(name: 'ayrilma_tarihi') String ayrilmaTarihi,
      @JsonKey(name: 'gorev') String gorev,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$KulupToplulukEtkModelCopyWithImpl<$Res,
        $Val extends KulupToplulukEtkModel>
    implements $KulupToplulukEtkModelCopyWith<$Res> {
  _$KulupToplulukEtkModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kulupAdi = null,
    Object? uyeTarihi = null,
    Object? ayrilmaTarihi = null,
    Object? gorev = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      kulupAdi: null == kulupAdi
          ? _value.kulupAdi
          : kulupAdi // ignore: cast_nullable_to_non_nullable
              as String,
      uyeTarihi: null == uyeTarihi
          ? _value.uyeTarihi
          : uyeTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      ayrilmaTarihi: null == ayrilmaTarihi
          ? _value.ayrilmaTarihi
          : ayrilmaTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      gorev: null == gorev
          ? _value.gorev
          : gorev // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KulupToplulukEtkModelImplCopyWith<$Res>
    implements $KulupToplulukEtkModelCopyWith<$Res> {
  factory _$$KulupToplulukEtkModelImplCopyWith(
          _$KulupToplulukEtkModelImpl value,
          $Res Function(_$KulupToplulukEtkModelImpl) then) =
      __$$KulupToplulukEtkModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'kulup_adi') String kulupAdi,
      @JsonKey(name: 'uye_tarihi') String uyeTarihi,
      @JsonKey(name: 'ayrilma_tarihi') String ayrilmaTarihi,
      @JsonKey(name: 'gorev') String gorev,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$KulupToplulukEtkModelImplCopyWithImpl<$Res>
    extends _$KulupToplulukEtkModelCopyWithImpl<$Res,
        _$KulupToplulukEtkModelImpl>
    implements _$$KulupToplulukEtkModelImplCopyWith<$Res> {
  __$$KulupToplulukEtkModelImplCopyWithImpl(_$KulupToplulukEtkModelImpl _value,
      $Res Function(_$KulupToplulukEtkModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kulupAdi = null,
    Object? uyeTarihi = null,
    Object? ayrilmaTarihi = null,
    Object? gorev = null,
    Object? aciklama = null,
  }) {
    return _then(_$KulupToplulukEtkModelImpl(
      kulupAdi: null == kulupAdi
          ? _value.kulupAdi
          : kulupAdi // ignore: cast_nullable_to_non_nullable
              as String,
      uyeTarihi: null == uyeTarihi
          ? _value.uyeTarihi
          : uyeTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      ayrilmaTarihi: null == ayrilmaTarihi
          ? _value.ayrilmaTarihi
          : ayrilmaTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      gorev: null == gorev
          ? _value.gorev
          : gorev // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KulupToplulukEtkModelImpl implements _KulupToplulukEtkModel {
  const _$KulupToplulukEtkModelImpl(
      {@JsonKey(name: 'kulup_adi') this.kulupAdi = '',
      @JsonKey(name: 'uye_tarihi') this.uyeTarihi = '',
      @JsonKey(name: 'ayrilma_tarihi') this.ayrilmaTarihi = '',
      @JsonKey(name: 'gorev') this.gorev = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$KulupToplulukEtkModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$KulupToplulukEtkModelImplFromJson(json);

  @override
  @JsonKey(name: 'kulup_adi')
  final String kulupAdi;
  @override
  @JsonKey(name: 'uye_tarihi')
  final String uyeTarihi;
  @override
  @JsonKey(name: 'ayrilma_tarihi')
  final String ayrilmaTarihi;
  @override
  @JsonKey(name: 'gorev')
  final String gorev;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'KulupToplulukEtkModel(kulupAdi: $kulupAdi, uyeTarihi: $uyeTarihi, ayrilmaTarihi: $ayrilmaTarihi, gorev: $gorev, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KulupToplulukEtkModelImpl &&
            (identical(other.kulupAdi, kulupAdi) ||
                other.kulupAdi == kulupAdi) &&
            (identical(other.uyeTarihi, uyeTarihi) ||
                other.uyeTarihi == uyeTarihi) &&
            (identical(other.ayrilmaTarihi, ayrilmaTarihi) ||
                other.ayrilmaTarihi == ayrilmaTarihi) &&
            (identical(other.gorev, gorev) || other.gorev == gorev) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, kulupAdi, uyeTarihi, ayrilmaTarihi, gorev, aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KulupToplulukEtkModelImplCopyWith<_$KulupToplulukEtkModelImpl>
      get copyWith => __$$KulupToplulukEtkModelImplCopyWithImpl<
          _$KulupToplulukEtkModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KulupToplulukEtkModelImplToJson(
      this,
    );
  }
}

abstract class _KulupToplulukEtkModel implements KulupToplulukEtkModel {
  const factory _KulupToplulukEtkModel(
          {@JsonKey(name: 'kulup_adi') final String kulupAdi,
          @JsonKey(name: 'uye_tarihi') final String uyeTarihi,
          @JsonKey(name: 'ayrilma_tarihi') final String ayrilmaTarihi,
          @JsonKey(name: 'gorev') final String gorev,
          @JsonKey(name: 'aciklama') final String aciklama}) =
      _$KulupToplulukEtkModelImpl;

  factory _KulupToplulukEtkModel.fromJson(Map<String, dynamic> json) =
      _$KulupToplulukEtkModelImpl.fromJson;

  @override
  @JsonKey(name: 'kulup_adi')
  String get kulupAdi;
  @override
  @JsonKey(name: 'uye_tarihi')
  String get uyeTarihi;
  @override
  @JsonKey(name: 'ayrilma_tarihi')
  String get ayrilmaTarihi;
  @override
  @JsonKey(name: 'gorev')
  String get gorev;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$KulupToplulukEtkModelImplCopyWith<_$KulupToplulukEtkModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DigerBilgilerEtkModel _$DigerBilgilerEtkModelFromJson(
    Map<String, dynamic> json) {
  return _DigerBilgilerEtkModel.fromJson(json);
}

/// @nodoc
mixin _$DigerBilgilerEtkModel {
  @JsonKey(name: 'turu')
  String get turu => throw _privateConstructorUsedError;
  @JsonKey(name: 'bilgi')
  String get bilgi => throw _privateConstructorUsedError;
  @JsonKey(name: 'seviyesi')
  String get seviyesi => throw _privateConstructorUsedError;
  @JsonKey(name: 'tarih')
  String get tarih => throw _privateConstructorUsedError;
  @JsonKey(name: 'belge')
  String get belge => throw _privateConstructorUsedError;
  @JsonKey(name: 'belge_verilis_tarihi')
  String get belgeVerilisTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'kurum')
  String get kurum => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DigerBilgilerEtkModelCopyWith<DigerBilgilerEtkModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DigerBilgilerEtkModelCopyWith<$Res> {
  factory $DigerBilgilerEtkModelCopyWith(DigerBilgilerEtkModel value,
          $Res Function(DigerBilgilerEtkModel) then) =
      _$DigerBilgilerEtkModelCopyWithImpl<$Res, DigerBilgilerEtkModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'turu') String turu,
      @JsonKey(name: 'bilgi') String bilgi,
      @JsonKey(name: 'seviyesi') String seviyesi,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'belge') String belge,
      @JsonKey(name: 'belge_verilis_tarihi') String belgeVerilisTarihi,
      @JsonKey(name: 'kurum') String kurum,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$DigerBilgilerEtkModelCopyWithImpl<$Res,
        $Val extends DigerBilgilerEtkModel>
    implements $DigerBilgilerEtkModelCopyWith<$Res> {
  _$DigerBilgilerEtkModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? turu = null,
    Object? bilgi = null,
    Object? seviyesi = null,
    Object? tarih = null,
    Object? belge = null,
    Object? belgeVerilisTarihi = null,
    Object? kurum = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      turu: null == turu
          ? _value.turu
          : turu // ignore: cast_nullable_to_non_nullable
              as String,
      bilgi: null == bilgi
          ? _value.bilgi
          : bilgi // ignore: cast_nullable_to_non_nullable
              as String,
      seviyesi: null == seviyesi
          ? _value.seviyesi
          : seviyesi // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      belge: null == belge
          ? _value.belge
          : belge // ignore: cast_nullable_to_non_nullable
              as String,
      belgeVerilisTarihi: null == belgeVerilisTarihi
          ? _value.belgeVerilisTarihi
          : belgeVerilisTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      kurum: null == kurum
          ? _value.kurum
          : kurum // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DigerBilgilerEtkModelImplCopyWith<$Res>
    implements $DigerBilgilerEtkModelCopyWith<$Res> {
  factory _$$DigerBilgilerEtkModelImplCopyWith(
          _$DigerBilgilerEtkModelImpl value,
          $Res Function(_$DigerBilgilerEtkModelImpl) then) =
      __$$DigerBilgilerEtkModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'turu') String turu,
      @JsonKey(name: 'bilgi') String bilgi,
      @JsonKey(name: 'seviyesi') String seviyesi,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'belge') String belge,
      @JsonKey(name: 'belge_verilis_tarihi') String belgeVerilisTarihi,
      @JsonKey(name: 'kurum') String kurum,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$DigerBilgilerEtkModelImplCopyWithImpl<$Res>
    extends _$DigerBilgilerEtkModelCopyWithImpl<$Res,
        _$DigerBilgilerEtkModelImpl>
    implements _$$DigerBilgilerEtkModelImplCopyWith<$Res> {
  __$$DigerBilgilerEtkModelImplCopyWithImpl(_$DigerBilgilerEtkModelImpl _value,
      $Res Function(_$DigerBilgilerEtkModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? turu = null,
    Object? bilgi = null,
    Object? seviyesi = null,
    Object? tarih = null,
    Object? belge = null,
    Object? belgeVerilisTarihi = null,
    Object? kurum = null,
    Object? aciklama = null,
  }) {
    return _then(_$DigerBilgilerEtkModelImpl(
      turu: null == turu
          ? _value.turu
          : turu // ignore: cast_nullable_to_non_nullable
              as String,
      bilgi: null == bilgi
          ? _value.bilgi
          : bilgi // ignore: cast_nullable_to_non_nullable
              as String,
      seviyesi: null == seviyesi
          ? _value.seviyesi
          : seviyesi // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      belge: null == belge
          ? _value.belge
          : belge // ignore: cast_nullable_to_non_nullable
              as String,
      belgeVerilisTarihi: null == belgeVerilisTarihi
          ? _value.belgeVerilisTarihi
          : belgeVerilisTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      kurum: null == kurum
          ? _value.kurum
          : kurum // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DigerBilgilerEtkModelImpl implements _DigerBilgilerEtkModel {
  const _$DigerBilgilerEtkModelImpl(
      {@JsonKey(name: 'turu') this.turu = '',
      @JsonKey(name: 'bilgi') this.bilgi = '',
      @JsonKey(name: 'seviyesi') this.seviyesi = '',
      @JsonKey(name: 'tarih') this.tarih = '',
      @JsonKey(name: 'belge') this.belge = '',
      @JsonKey(name: 'belge_verilis_tarihi') this.belgeVerilisTarihi = '',
      @JsonKey(name: 'kurum') this.kurum = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$DigerBilgilerEtkModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DigerBilgilerEtkModelImplFromJson(json);

  @override
  @JsonKey(name: 'turu')
  final String turu;
  @override
  @JsonKey(name: 'bilgi')
  final String bilgi;
  @override
  @JsonKey(name: 'seviyesi')
  final String seviyesi;
  @override
  @JsonKey(name: 'tarih')
  final String tarih;
  @override
  @JsonKey(name: 'belge')
  final String belge;
  @override
  @JsonKey(name: 'belge_verilis_tarihi')
  final String belgeVerilisTarihi;
  @override
  @JsonKey(name: 'kurum')
  final String kurum;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'DigerBilgilerEtkModel(turu: $turu, bilgi: $bilgi, seviyesi: $seviyesi, tarih: $tarih, belge: $belge, belgeVerilisTarihi: $belgeVerilisTarihi, kurum: $kurum, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DigerBilgilerEtkModelImpl &&
            (identical(other.turu, turu) || other.turu == turu) &&
            (identical(other.bilgi, bilgi) || other.bilgi == bilgi) &&
            (identical(other.seviyesi, seviyesi) ||
                other.seviyesi == seviyesi) &&
            (identical(other.tarih, tarih) || other.tarih == tarih) &&
            (identical(other.belge, belge) || other.belge == belge) &&
            (identical(other.belgeVerilisTarihi, belgeVerilisTarihi) ||
                other.belgeVerilisTarihi == belgeVerilisTarihi) &&
            (identical(other.kurum, kurum) || other.kurum == kurum) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, turu, bilgi, seviyesi, tarih,
      belge, belgeVerilisTarihi, kurum, aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DigerBilgilerEtkModelImplCopyWith<_$DigerBilgilerEtkModelImpl>
      get copyWith => __$$DigerBilgilerEtkModelImplCopyWithImpl<
          _$DigerBilgilerEtkModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DigerBilgilerEtkModelImplToJson(
      this,
    );
  }
}

abstract class _DigerBilgilerEtkModel implements DigerBilgilerEtkModel {
  const factory _DigerBilgilerEtkModel(
      {@JsonKey(name: 'turu') final String turu,
      @JsonKey(name: 'bilgi') final String bilgi,
      @JsonKey(name: 'seviyesi') final String seviyesi,
      @JsonKey(name: 'tarih') final String tarih,
      @JsonKey(name: 'belge') final String belge,
      @JsonKey(name: 'belge_verilis_tarihi') final String belgeVerilisTarihi,
      @JsonKey(name: 'kurum') final String kurum,
      @JsonKey(name: 'aciklama')
      final String aciklama}) = _$DigerBilgilerEtkModelImpl;

  factory _DigerBilgilerEtkModel.fromJson(Map<String, dynamic> json) =
      _$DigerBilgilerEtkModelImpl.fromJson;

  @override
  @JsonKey(name: 'turu')
  String get turu;
  @override
  @JsonKey(name: 'bilgi')
  String get bilgi;
  @override
  @JsonKey(name: 'seviyesi')
  String get seviyesi;
  @override
  @JsonKey(name: 'tarih')
  String get tarih;
  @override
  @JsonKey(name: 'belge')
  String get belge;
  @override
  @JsonKey(name: 'belge_verilis_tarihi')
  String get belgeVerilisTarihi;
  @override
  @JsonKey(name: 'kurum')
  String get kurum;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$DigerBilgilerEtkModelImplCopyWith<_$DigerBilgilerEtkModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

KayitDondurmaModel _$KayitDondurmaModelFromJson(Map<String, dynamic> json) {
  return _KayitDondurmaModel.fromJson(json);
}

/// @nodoc
mixin _$KayitDondurmaModel {
  @JsonKey(name: 'nedeni')
  String get nedeni => throw _privateConstructorUsedError;
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'sure')
  String get sure => throw _privateConstructorUsedError;
  @JsonKey(name: 'karar_tarihi')
  String get kararTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'karar_sayisi')
  String get kararSayisi => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KayitDondurmaModelCopyWith<KayitDondurmaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KayitDondurmaModelCopyWith<$Res> {
  factory $KayitDondurmaModelCopyWith(
          KayitDondurmaModel value, $Res Function(KayitDondurmaModel) then) =
      _$KayitDondurmaModelCopyWithImpl<$Res, KayitDondurmaModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'nedeni') String nedeni,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'sure') String sure,
      @JsonKey(name: 'karar_tarihi') String kararTarihi,
      @JsonKey(name: 'karar_sayisi') String kararSayisi,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$KayitDondurmaModelCopyWithImpl<$Res, $Val extends KayitDondurmaModel>
    implements $KayitDondurmaModelCopyWith<$Res> {
  _$KayitDondurmaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nedeni = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? sure = null,
    Object? kararTarihi = null,
    Object? kararSayisi = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      nedeni: null == nedeni
          ? _value.nedeni
          : nedeni // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      sure: null == sure
          ? _value.sure
          : sure // ignore: cast_nullable_to_non_nullable
              as String,
      kararTarihi: null == kararTarihi
          ? _value.kararTarihi
          : kararTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayisi: null == kararSayisi
          ? _value.kararSayisi
          : kararSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KayitDondurmaModelImplCopyWith<$Res>
    implements $KayitDondurmaModelCopyWith<$Res> {
  factory _$$KayitDondurmaModelImplCopyWith(_$KayitDondurmaModelImpl value,
          $Res Function(_$KayitDondurmaModelImpl) then) =
      __$$KayitDondurmaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'nedeni') String nedeni,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'sure') String sure,
      @JsonKey(name: 'karar_tarihi') String kararTarihi,
      @JsonKey(name: 'karar_sayisi') String kararSayisi,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$KayitDondurmaModelImplCopyWithImpl<$Res>
    extends _$KayitDondurmaModelCopyWithImpl<$Res, _$KayitDondurmaModelImpl>
    implements _$$KayitDondurmaModelImplCopyWith<$Res> {
  __$$KayitDondurmaModelImplCopyWithImpl(_$KayitDondurmaModelImpl _value,
      $Res Function(_$KayitDondurmaModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nedeni = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? sure = null,
    Object? kararTarihi = null,
    Object? kararSayisi = null,
    Object? aciklama = null,
  }) {
    return _then(_$KayitDondurmaModelImpl(
      nedeni: null == nedeni
          ? _value.nedeni
          : nedeni // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      sure: null == sure
          ? _value.sure
          : sure // ignore: cast_nullable_to_non_nullable
              as String,
      kararTarihi: null == kararTarihi
          ? _value.kararTarihi
          : kararTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayisi: null == kararSayisi
          ? _value.kararSayisi
          : kararSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KayitDondurmaModelImpl implements _KayitDondurmaModel {
  const _$KayitDondurmaModelImpl(
      {@JsonKey(name: 'nedeni') this.nedeni = '',
      @JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'sure') this.sure = '',
      @JsonKey(name: 'karar_tarihi') this.kararTarihi = '',
      @JsonKey(name: 'karar_sayisi') this.kararSayisi = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$KayitDondurmaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$KayitDondurmaModelImplFromJson(json);

  @override
  @JsonKey(name: 'nedeni')
  final String nedeni;
  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'sure')
  final String sure;
  @override
  @JsonKey(name: 'karar_tarihi')
  final String kararTarihi;
  @override
  @JsonKey(name: 'karar_sayisi')
  final String kararSayisi;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'KayitDondurmaModel(nedeni: $nedeni, ogretimYili: $ogretimYili, donemi: $donemi, sure: $sure, kararTarihi: $kararTarihi, kararSayisi: $kararSayisi, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KayitDondurmaModelImpl &&
            (identical(other.nedeni, nedeni) || other.nedeni == nedeni) &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.sure, sure) || other.sure == sure) &&
            (identical(other.kararTarihi, kararTarihi) ||
                other.kararTarihi == kararTarihi) &&
            (identical(other.kararSayisi, kararSayisi) ||
                other.kararSayisi == kararSayisi) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, nedeni, ogretimYili, donemi,
      sure, kararTarihi, kararSayisi, aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KayitDondurmaModelImplCopyWith<_$KayitDondurmaModelImpl> get copyWith =>
      __$$KayitDondurmaModelImplCopyWithImpl<_$KayitDondurmaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KayitDondurmaModelImplToJson(
      this,
    );
  }
}

abstract class _KayitDondurmaModel implements KayitDondurmaModel {
  const factory _KayitDondurmaModel(
          {@JsonKey(name: 'nedeni') final String nedeni,
          @JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'sure') final String sure,
          @JsonKey(name: 'karar_tarihi') final String kararTarihi,
          @JsonKey(name: 'karar_sayisi') final String kararSayisi,
          @JsonKey(name: 'aciklama') final String aciklama}) =
      _$KayitDondurmaModelImpl;

  factory _KayitDondurmaModel.fromJson(Map<String, dynamic> json) =
      _$KayitDondurmaModelImpl.fromJson;

  @override
  @JsonKey(name: 'nedeni')
  String get nedeni;
  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'sure')
  String get sure;
  @override
  @JsonKey(name: 'karar_tarihi')
  String get kararTarihi;
  @override
  @JsonKey(name: 'karar_sayisi')
  String get kararSayisi;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$KayitDondurmaModelImplCopyWith<_$KayitDondurmaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OnurYuksekOnurModel _$OnurYuksekOnurModelFromJson(Map<String, dynamic> json) {
  return _OnurYuksekOnurModel.fromJson(json);
}

/// @nodoc
mixin _$OnurYuksekOnurModel {
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'onur_durumu')
  String get onurDurumu => throw _privateConstructorUsedError;
  @JsonKey(name: 'karar_tarih')
  String get kararTarih => throw _privateConstructorUsedError;
  @JsonKey(name: 'karar_sayi')
  String get kararSayi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OnurYuksekOnurModelCopyWith<OnurYuksekOnurModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnurYuksekOnurModelCopyWith<$Res> {
  factory $OnurYuksekOnurModelCopyWith(
          OnurYuksekOnurModel value, $Res Function(OnurYuksekOnurModel) then) =
      _$OnurYuksekOnurModelCopyWithImpl<$Res, OnurYuksekOnurModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'onur_durumu') String onurDurumu,
      @JsonKey(name: 'karar_tarih') String kararTarih,
      @JsonKey(name: 'karar_sayi') String kararSayi});
}

/// @nodoc
class _$OnurYuksekOnurModelCopyWithImpl<$Res, $Val extends OnurYuksekOnurModel>
    implements $OnurYuksekOnurModelCopyWith<$Res> {
  _$OnurYuksekOnurModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? onurDurumu = null,
    Object? kararTarih = null,
    Object? kararSayi = null,
  }) {
    return _then(_value.copyWith(
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      onurDurumu: null == onurDurumu
          ? _value.onurDurumu
          : onurDurumu // ignore: cast_nullable_to_non_nullable
              as String,
      kararTarih: null == kararTarih
          ? _value.kararTarih
          : kararTarih // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayi: null == kararSayi
          ? _value.kararSayi
          : kararSayi // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnurYuksekOnurModelImplCopyWith<$Res>
    implements $OnurYuksekOnurModelCopyWith<$Res> {
  factory _$$OnurYuksekOnurModelImplCopyWith(_$OnurYuksekOnurModelImpl value,
          $Res Function(_$OnurYuksekOnurModelImpl) then) =
      __$$OnurYuksekOnurModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'onur_durumu') String onurDurumu,
      @JsonKey(name: 'karar_tarih') String kararTarih,
      @JsonKey(name: 'karar_sayi') String kararSayi});
}

/// @nodoc
class __$$OnurYuksekOnurModelImplCopyWithImpl<$Res>
    extends _$OnurYuksekOnurModelCopyWithImpl<$Res, _$OnurYuksekOnurModelImpl>
    implements _$$OnurYuksekOnurModelImplCopyWith<$Res> {
  __$$OnurYuksekOnurModelImplCopyWithImpl(_$OnurYuksekOnurModelImpl _value,
      $Res Function(_$OnurYuksekOnurModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? onurDurumu = null,
    Object? kararTarih = null,
    Object? kararSayi = null,
  }) {
    return _then(_$OnurYuksekOnurModelImpl(
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      onurDurumu: null == onurDurumu
          ? _value.onurDurumu
          : onurDurumu // ignore: cast_nullable_to_non_nullable
              as String,
      kararTarih: null == kararTarih
          ? _value.kararTarih
          : kararTarih // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayi: null == kararSayi
          ? _value.kararSayi
          : kararSayi // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnurYuksekOnurModelImpl implements _OnurYuksekOnurModel {
  const _$OnurYuksekOnurModelImpl(
      {@JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'onur_durumu') this.onurDurumu = '',
      @JsonKey(name: 'karar_tarih') this.kararTarih = '',
      @JsonKey(name: 'karar_sayi') this.kararSayi = ''});

  factory _$OnurYuksekOnurModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnurYuksekOnurModelImplFromJson(json);

  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'onur_durumu')
  final String onurDurumu;
  @override
  @JsonKey(name: 'karar_tarih')
  final String kararTarih;
  @override
  @JsonKey(name: 'karar_sayi')
  final String kararSayi;

  @override
  String toString() {
    return 'OnurYuksekOnurModel(ogretimYili: $ogretimYili, donemi: $donemi, onurDurumu: $onurDurumu, kararTarih: $kararTarih, kararSayi: $kararSayi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnurYuksekOnurModelImpl &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.onurDurumu, onurDurumu) ||
                other.onurDurumu == onurDurumu) &&
            (identical(other.kararTarih, kararTarih) ||
                other.kararTarih == kararTarih) &&
            (identical(other.kararSayi, kararSayi) ||
                other.kararSayi == kararSayi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, ogretimYili, donemi, onurDurumu, kararTarih, kararSayi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnurYuksekOnurModelImplCopyWith<_$OnurYuksekOnurModelImpl> get copyWith =>
      __$$OnurYuksekOnurModelImplCopyWithImpl<_$OnurYuksekOnurModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnurYuksekOnurModelImplToJson(
      this,
    );
  }
}

abstract class _OnurYuksekOnurModel implements OnurYuksekOnurModel {
  const factory _OnurYuksekOnurModel(
          {@JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'onur_durumu') final String onurDurumu,
          @JsonKey(name: 'karar_tarih') final String kararTarih,
          @JsonKey(name: 'karar_sayi') final String kararSayi}) =
      _$OnurYuksekOnurModelImpl;

  factory _OnurYuksekOnurModel.fromJson(Map<String, dynamic> json) =
      _$OnurYuksekOnurModelImpl.fromJson;

  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'onur_durumu')
  String get onurDurumu;
  @override
  @JsonKey(name: 'karar_tarih')
  String get kararTarih;
  @override
  @JsonKey(name: 'karar_sayi')
  String get kararSayi;
  @override
  @JsonKey(ignore: true)
  _$$OnurYuksekOnurModelImplCopyWith<_$OnurYuksekOnurModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

YonetimKuruluKararModel _$YonetimKuruluKararModelFromJson(
    Map<String, dynamic> json) {
  return _YonetimKuruluKararModel.fromJson(json);
}

/// @nodoc
mixin _$YonetimKuruluKararModel {
  @JsonKey(name: 'karar_tarihi')
  String get kararTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'karar_sayisi')
  String get kararSayisi => throw _privateConstructorUsedError;
  @JsonKey(name: 'karari_veren_kurum')
  String get karariVerenKurum => throw _privateConstructorUsedError;
  @JsonKey(name: 'turu')
  String get turu => throw _privateConstructorUsedError;
  @JsonKey(name: 'ilgili_makam_org_ad')
  String get ilgiliMakamOrgAd => throw _privateConstructorUsedError;
  @JsonKey(name: 'konusu_ve_ozeti')
  String get konusuVeOzeti => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $YonetimKuruluKararModelCopyWith<YonetimKuruluKararModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YonetimKuruluKararModelCopyWith<$Res> {
  factory $YonetimKuruluKararModelCopyWith(YonetimKuruluKararModel value,
          $Res Function(YonetimKuruluKararModel) then) =
      _$YonetimKuruluKararModelCopyWithImpl<$Res, YonetimKuruluKararModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'karar_tarihi') String kararTarihi,
      @JsonKey(name: 'karar_sayisi') String kararSayisi,
      @JsonKey(name: 'karari_veren_kurum') String karariVerenKurum,
      @JsonKey(name: 'turu') String turu,
      @JsonKey(name: 'ilgili_makam_org_ad') String ilgiliMakamOrgAd,
      @JsonKey(name: 'konusu_ve_ozeti') String konusuVeOzeti});
}

/// @nodoc
class _$YonetimKuruluKararModelCopyWithImpl<$Res,
        $Val extends YonetimKuruluKararModel>
    implements $YonetimKuruluKararModelCopyWith<$Res> {
  _$YonetimKuruluKararModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kararTarihi = null,
    Object? kararSayisi = null,
    Object? karariVerenKurum = null,
    Object? turu = null,
    Object? ilgiliMakamOrgAd = null,
    Object? konusuVeOzeti = null,
  }) {
    return _then(_value.copyWith(
      kararTarihi: null == kararTarihi
          ? _value.kararTarihi
          : kararTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayisi: null == kararSayisi
          ? _value.kararSayisi
          : kararSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      karariVerenKurum: null == karariVerenKurum
          ? _value.karariVerenKurum
          : karariVerenKurum // ignore: cast_nullable_to_non_nullable
              as String,
      turu: null == turu
          ? _value.turu
          : turu // ignore: cast_nullable_to_non_nullable
              as String,
      ilgiliMakamOrgAd: null == ilgiliMakamOrgAd
          ? _value.ilgiliMakamOrgAd
          : ilgiliMakamOrgAd // ignore: cast_nullable_to_non_nullable
              as String,
      konusuVeOzeti: null == konusuVeOzeti
          ? _value.konusuVeOzeti
          : konusuVeOzeti // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$YonetimKuruluKararModelImplCopyWith<$Res>
    implements $YonetimKuruluKararModelCopyWith<$Res> {
  factory _$$YonetimKuruluKararModelImplCopyWith(
          _$YonetimKuruluKararModelImpl value,
          $Res Function(_$YonetimKuruluKararModelImpl) then) =
      __$$YonetimKuruluKararModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'karar_tarihi') String kararTarihi,
      @JsonKey(name: 'karar_sayisi') String kararSayisi,
      @JsonKey(name: 'karari_veren_kurum') String karariVerenKurum,
      @JsonKey(name: 'turu') String turu,
      @JsonKey(name: 'ilgili_makam_org_ad') String ilgiliMakamOrgAd,
      @JsonKey(name: 'konusu_ve_ozeti') String konusuVeOzeti});
}

/// @nodoc
class __$$YonetimKuruluKararModelImplCopyWithImpl<$Res>
    extends _$YonetimKuruluKararModelCopyWithImpl<$Res,
        _$YonetimKuruluKararModelImpl>
    implements _$$YonetimKuruluKararModelImplCopyWith<$Res> {
  __$$YonetimKuruluKararModelImplCopyWithImpl(
      _$YonetimKuruluKararModelImpl _value,
      $Res Function(_$YonetimKuruluKararModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kararTarihi = null,
    Object? kararSayisi = null,
    Object? karariVerenKurum = null,
    Object? turu = null,
    Object? ilgiliMakamOrgAd = null,
    Object? konusuVeOzeti = null,
  }) {
    return _then(_$YonetimKuruluKararModelImpl(
      kararTarihi: null == kararTarihi
          ? _value.kararTarihi
          : kararTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      kararSayisi: null == kararSayisi
          ? _value.kararSayisi
          : kararSayisi // ignore: cast_nullable_to_non_nullable
              as String,
      karariVerenKurum: null == karariVerenKurum
          ? _value.karariVerenKurum
          : karariVerenKurum // ignore: cast_nullable_to_non_nullable
              as String,
      turu: null == turu
          ? _value.turu
          : turu // ignore: cast_nullable_to_non_nullable
              as String,
      ilgiliMakamOrgAd: null == ilgiliMakamOrgAd
          ? _value.ilgiliMakamOrgAd
          : ilgiliMakamOrgAd // ignore: cast_nullable_to_non_nullable
              as String,
      konusuVeOzeti: null == konusuVeOzeti
          ? _value.konusuVeOzeti
          : konusuVeOzeti // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$YonetimKuruluKararModelImpl implements _YonetimKuruluKararModel {
  const _$YonetimKuruluKararModelImpl(
      {@JsonKey(name: 'karar_tarihi') this.kararTarihi = '',
      @JsonKey(name: 'karar_sayisi') this.kararSayisi = '',
      @JsonKey(name: 'karari_veren_kurum') this.karariVerenKurum = '',
      @JsonKey(name: 'turu') this.turu = '',
      @JsonKey(name: 'ilgili_makam_org_ad') this.ilgiliMakamOrgAd = '',
      @JsonKey(name: 'konusu_ve_ozeti') this.konusuVeOzeti = ''});

  factory _$YonetimKuruluKararModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$YonetimKuruluKararModelImplFromJson(json);

  @override
  @JsonKey(name: 'karar_tarihi')
  final String kararTarihi;
  @override
  @JsonKey(name: 'karar_sayisi')
  final String kararSayisi;
  @override
  @JsonKey(name: 'karari_veren_kurum')
  final String karariVerenKurum;
  @override
  @JsonKey(name: 'turu')
  final String turu;
  @override
  @JsonKey(name: 'ilgili_makam_org_ad')
  final String ilgiliMakamOrgAd;
  @override
  @JsonKey(name: 'konusu_ve_ozeti')
  final String konusuVeOzeti;

  @override
  String toString() {
    return 'YonetimKuruluKararModel(kararTarihi: $kararTarihi, kararSayisi: $kararSayisi, karariVerenKurum: $karariVerenKurum, turu: $turu, ilgiliMakamOrgAd: $ilgiliMakamOrgAd, konusuVeOzeti: $konusuVeOzeti)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$YonetimKuruluKararModelImpl &&
            (identical(other.kararTarihi, kararTarihi) ||
                other.kararTarihi == kararTarihi) &&
            (identical(other.kararSayisi, kararSayisi) ||
                other.kararSayisi == kararSayisi) &&
            (identical(other.karariVerenKurum, karariVerenKurum) ||
                other.karariVerenKurum == karariVerenKurum) &&
            (identical(other.turu, turu) || other.turu == turu) &&
            (identical(other.ilgiliMakamOrgAd, ilgiliMakamOrgAd) ||
                other.ilgiliMakamOrgAd == ilgiliMakamOrgAd) &&
            (identical(other.konusuVeOzeti, konusuVeOzeti) ||
                other.konusuVeOzeti == konusuVeOzeti));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, kararTarihi, kararSayisi,
      karariVerenKurum, turu, ilgiliMakamOrgAd, konusuVeOzeti);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$YonetimKuruluKararModelImplCopyWith<_$YonetimKuruluKararModelImpl>
      get copyWith => __$$YonetimKuruluKararModelImplCopyWithImpl<
          _$YonetimKuruluKararModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$YonetimKuruluKararModelImplToJson(
      this,
    );
  }
}

abstract class _YonetimKuruluKararModel implements YonetimKuruluKararModel {
  const factory _YonetimKuruluKararModel(
          {@JsonKey(name: 'karar_tarihi') final String kararTarihi,
          @JsonKey(name: 'karar_sayisi') final String kararSayisi,
          @JsonKey(name: 'karari_veren_kurum') final String karariVerenKurum,
          @JsonKey(name: 'turu') final String turu,
          @JsonKey(name: 'ilgili_makam_org_ad') final String ilgiliMakamOrgAd,
          @JsonKey(name: 'konusu_ve_ozeti') final String konusuVeOzeti}) =
      _$YonetimKuruluKararModelImpl;

  factory _YonetimKuruluKararModel.fromJson(Map<String, dynamic> json) =
      _$YonetimKuruluKararModelImpl.fromJson;

  @override
  @JsonKey(name: 'karar_tarihi')
  String get kararTarihi;
  @override
  @JsonKey(name: 'karar_sayisi')
  String get kararSayisi;
  @override
  @JsonKey(name: 'karari_veren_kurum')
  String get karariVerenKurum;
  @override
  @JsonKey(name: 'turu')
  String get turu;
  @override
  @JsonKey(name: 'ilgili_makam_org_ad')
  String get ilgiliMakamOrgAd;
  @override
  @JsonKey(name: 'konusu_ve_ozeti')
  String get konusuVeOzeti;
  @override
  @JsonKey(ignore: true)
  _$$YonetimKuruluKararModelImplCopyWith<_$YonetimKuruluKararModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SeminerBilgisiModel _$SeminerBilgisiModelFromJson(Map<String, dynamic> json) {
  return _SeminerBilgisiModel.fromJson(json);
}

/// @nodoc
mixin _$SeminerBilgisiModel {
  @JsonKey(name: 'seminer_konusu')
  String get seminerKonusu => throw _privateConstructorUsedError;
  @JsonKey(name: 'tarih')
  String get tarih => throw _privateConstructorUsedError;
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donem')
  String get donem => throw _privateConstructorUsedError;
  @JsonKey(name: 'durumu')
  String get durumu => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SeminerBilgisiModelCopyWith<SeminerBilgisiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SeminerBilgisiModelCopyWith<$Res> {
  factory $SeminerBilgisiModelCopyWith(
          SeminerBilgisiModel value, $Res Function(SeminerBilgisiModel) then) =
      _$SeminerBilgisiModelCopyWithImpl<$Res, SeminerBilgisiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'seminer_konusu') String seminerKonusu,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donem') String donem,
      @JsonKey(name: 'durumu') String durumu,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$SeminerBilgisiModelCopyWithImpl<$Res, $Val extends SeminerBilgisiModel>
    implements $SeminerBilgisiModelCopyWith<$Res> {
  _$SeminerBilgisiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? seminerKonusu = null,
    Object? tarih = null,
    Object? ogretimYili = null,
    Object? donem = null,
    Object? durumu = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      seminerKonusu: null == seminerKonusu
          ? _value.seminerKonusu
          : seminerKonusu // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donem: null == donem
          ? _value.donem
          : donem // ignore: cast_nullable_to_non_nullable
              as String,
      durumu: null == durumu
          ? _value.durumu
          : durumu // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SeminerBilgisiModelImplCopyWith<$Res>
    implements $SeminerBilgisiModelCopyWith<$Res> {
  factory _$$SeminerBilgisiModelImplCopyWith(_$SeminerBilgisiModelImpl value,
          $Res Function(_$SeminerBilgisiModelImpl) then) =
      __$$SeminerBilgisiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'seminer_konusu') String seminerKonusu,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donem') String donem,
      @JsonKey(name: 'durumu') String durumu,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$SeminerBilgisiModelImplCopyWithImpl<$Res>
    extends _$SeminerBilgisiModelCopyWithImpl<$Res, _$SeminerBilgisiModelImpl>
    implements _$$SeminerBilgisiModelImplCopyWith<$Res> {
  __$$SeminerBilgisiModelImplCopyWithImpl(_$SeminerBilgisiModelImpl _value,
      $Res Function(_$SeminerBilgisiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? seminerKonusu = null,
    Object? tarih = null,
    Object? ogretimYili = null,
    Object? donem = null,
    Object? durumu = null,
    Object? aciklama = null,
  }) {
    return _then(_$SeminerBilgisiModelImpl(
      seminerKonusu: null == seminerKonusu
          ? _value.seminerKonusu
          : seminerKonusu // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donem: null == donem
          ? _value.donem
          : donem // ignore: cast_nullable_to_non_nullable
              as String,
      durumu: null == durumu
          ? _value.durumu
          : durumu // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SeminerBilgisiModelImpl implements _SeminerBilgisiModel {
  const _$SeminerBilgisiModelImpl(
      {@JsonKey(name: 'seminer_konusu') this.seminerKonusu = '',
      @JsonKey(name: 'tarih') this.tarih = '',
      @JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donem') this.donem = '',
      @JsonKey(name: 'durumu') this.durumu = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$SeminerBilgisiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SeminerBilgisiModelImplFromJson(json);

  @override
  @JsonKey(name: 'seminer_konusu')
  final String seminerKonusu;
  @override
  @JsonKey(name: 'tarih')
  final String tarih;
  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donem')
  final String donem;
  @override
  @JsonKey(name: 'durumu')
  final String durumu;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'SeminerBilgisiModel(seminerKonusu: $seminerKonusu, tarih: $tarih, ogretimYili: $ogretimYili, donem: $donem, durumu: $durumu, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SeminerBilgisiModelImpl &&
            (identical(other.seminerKonusu, seminerKonusu) ||
                other.seminerKonusu == seminerKonusu) &&
            (identical(other.tarih, tarih) || other.tarih == tarih) &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donem, donem) || other.donem == donem) &&
            (identical(other.durumu, durumu) || other.durumu == durumu) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, seminerKonusu, tarih, ogretimYili, donem, durumu, aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SeminerBilgisiModelImplCopyWith<_$SeminerBilgisiModelImpl> get copyWith =>
      __$$SeminerBilgisiModelImplCopyWithImpl<_$SeminerBilgisiModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SeminerBilgisiModelImplToJson(
      this,
    );
  }
}

abstract class _SeminerBilgisiModel implements SeminerBilgisiModel {
  const factory _SeminerBilgisiModel(
          {@JsonKey(name: 'seminer_konusu') final String seminerKonusu,
          @JsonKey(name: 'tarih') final String tarih,
          @JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donem') final String donem,
          @JsonKey(name: 'durumu') final String durumu,
          @JsonKey(name: 'aciklama') final String aciklama}) =
      _$SeminerBilgisiModelImpl;

  factory _SeminerBilgisiModel.fromJson(Map<String, dynamic> json) =
      _$SeminerBilgisiModelImpl.fromJson;

  @override
  @JsonKey(name: 'seminer_konusu')
  String get seminerKonusu;
  @override
  @JsonKey(name: 'tarih')
  String get tarih;
  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donem')
  String get donem;
  @override
  @JsonKey(name: 'durumu')
  String get durumu;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$SeminerBilgisiModelImplCopyWith<_$SeminerBilgisiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

YeterlilikBilgisiModel _$YeterlilikBilgisiModelFromJson(
    Map<String, dynamic> json) {
  return _YeterlilikBilgisiModel.fromJson(json);
}

/// @nodoc
mixin _$YeterlilikBilgisiModel {
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'sonuc')
  String get sonuc => throw _privateConstructorUsedError;
  @JsonKey(name: 'yazili_notu_ort')
  String get yaziliNotuOrt => throw _privateConstructorUsedError;
  @JsonKey(name: 'sozlu_notu_ort')
  String get sozluNotuOrt => throw _privateConstructorUsedError;
  @JsonKey(name: 'genel_not_ort')
  String get genelNotOrt => throw _privateConstructorUsedError;
  @JsonKey(name: 'harf_kodu')
  String get harfKodu => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $YeterlilikBilgisiModelCopyWith<YeterlilikBilgisiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YeterlilikBilgisiModelCopyWith<$Res> {
  factory $YeterlilikBilgisiModelCopyWith(YeterlilikBilgisiModel value,
          $Res Function(YeterlilikBilgisiModel) then) =
      _$YeterlilikBilgisiModelCopyWithImpl<$Res, YeterlilikBilgisiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'sonuc') String sonuc,
      @JsonKey(name: 'yazili_notu_ort') String yaziliNotuOrt,
      @JsonKey(name: 'sozlu_notu_ort') String sozluNotuOrt,
      @JsonKey(name: 'genel_not_ort') String genelNotOrt,
      @JsonKey(name: 'harf_kodu') String harfKodu});
}

/// @nodoc
class _$YeterlilikBilgisiModelCopyWithImpl<$Res,
        $Val extends YeterlilikBilgisiModel>
    implements $YeterlilikBilgisiModelCopyWith<$Res> {
  _$YeterlilikBilgisiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sinavTarihi = null,
    Object? sonuc = null,
    Object? yaziliNotuOrt = null,
    Object? sozluNotuOrt = null,
    Object? genelNotOrt = null,
    Object? harfKodu = null,
  }) {
    return _then(_value.copyWith(
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      sonuc: null == sonuc
          ? _value.sonuc
          : sonuc // ignore: cast_nullable_to_non_nullable
              as String,
      yaziliNotuOrt: null == yaziliNotuOrt
          ? _value.yaziliNotuOrt
          : yaziliNotuOrt // ignore: cast_nullable_to_non_nullable
              as String,
      sozluNotuOrt: null == sozluNotuOrt
          ? _value.sozluNotuOrt
          : sozluNotuOrt // ignore: cast_nullable_to_non_nullable
              as String,
      genelNotOrt: null == genelNotOrt
          ? _value.genelNotOrt
          : genelNotOrt // ignore: cast_nullable_to_non_nullable
              as String,
      harfKodu: null == harfKodu
          ? _value.harfKodu
          : harfKodu // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$YeterlilikBilgisiModelImplCopyWith<$Res>
    implements $YeterlilikBilgisiModelCopyWith<$Res> {
  factory _$$YeterlilikBilgisiModelImplCopyWith(
          _$YeterlilikBilgisiModelImpl value,
          $Res Function(_$YeterlilikBilgisiModelImpl) then) =
      __$$YeterlilikBilgisiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'sonuc') String sonuc,
      @JsonKey(name: 'yazili_notu_ort') String yaziliNotuOrt,
      @JsonKey(name: 'sozlu_notu_ort') String sozluNotuOrt,
      @JsonKey(name: 'genel_not_ort') String genelNotOrt,
      @JsonKey(name: 'harf_kodu') String harfKodu});
}

/// @nodoc
class __$$YeterlilikBilgisiModelImplCopyWithImpl<$Res>
    extends _$YeterlilikBilgisiModelCopyWithImpl<$Res,
        _$YeterlilikBilgisiModelImpl>
    implements _$$YeterlilikBilgisiModelImplCopyWith<$Res> {
  __$$YeterlilikBilgisiModelImplCopyWithImpl(
      _$YeterlilikBilgisiModelImpl _value,
      $Res Function(_$YeterlilikBilgisiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sinavTarihi = null,
    Object? sonuc = null,
    Object? yaziliNotuOrt = null,
    Object? sozluNotuOrt = null,
    Object? genelNotOrt = null,
    Object? harfKodu = null,
  }) {
    return _then(_$YeterlilikBilgisiModelImpl(
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      sonuc: null == sonuc
          ? _value.sonuc
          : sonuc // ignore: cast_nullable_to_non_nullable
              as String,
      yaziliNotuOrt: null == yaziliNotuOrt
          ? _value.yaziliNotuOrt
          : yaziliNotuOrt // ignore: cast_nullable_to_non_nullable
              as String,
      sozluNotuOrt: null == sozluNotuOrt
          ? _value.sozluNotuOrt
          : sozluNotuOrt // ignore: cast_nullable_to_non_nullable
              as String,
      genelNotOrt: null == genelNotOrt
          ? _value.genelNotOrt
          : genelNotOrt // ignore: cast_nullable_to_non_nullable
              as String,
      harfKodu: null == harfKodu
          ? _value.harfKodu
          : harfKodu // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$YeterlilikBilgisiModelImpl implements _YeterlilikBilgisiModel {
  const _$YeterlilikBilgisiModelImpl(
      {@JsonKey(name: 'sinav_tarihi') this.sinavTarihi = '',
      @JsonKey(name: 'sonuc') this.sonuc = '',
      @JsonKey(name: 'yazili_notu_ort') this.yaziliNotuOrt = '',
      @JsonKey(name: 'sozlu_notu_ort') this.sozluNotuOrt = '',
      @JsonKey(name: 'genel_not_ort') this.genelNotOrt = '',
      @JsonKey(name: 'harf_kodu') this.harfKodu = ''});

  factory _$YeterlilikBilgisiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$YeterlilikBilgisiModelImplFromJson(json);

  @override
  @JsonKey(name: 'sinav_tarihi')
  final String sinavTarihi;
  @override
  @JsonKey(name: 'sonuc')
  final String sonuc;
  @override
  @JsonKey(name: 'yazili_notu_ort')
  final String yaziliNotuOrt;
  @override
  @JsonKey(name: 'sozlu_notu_ort')
  final String sozluNotuOrt;
  @override
  @JsonKey(name: 'genel_not_ort')
  final String genelNotOrt;
  @override
  @JsonKey(name: 'harf_kodu')
  final String harfKodu;

  @override
  String toString() {
    return 'YeterlilikBilgisiModel(sinavTarihi: $sinavTarihi, sonuc: $sonuc, yaziliNotuOrt: $yaziliNotuOrt, sozluNotuOrt: $sozluNotuOrt, genelNotOrt: $genelNotOrt, harfKodu: $harfKodu)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$YeterlilikBilgisiModelImpl &&
            (identical(other.sinavTarihi, sinavTarihi) ||
                other.sinavTarihi == sinavTarihi) &&
            (identical(other.sonuc, sonuc) || other.sonuc == sonuc) &&
            (identical(other.yaziliNotuOrt, yaziliNotuOrt) ||
                other.yaziliNotuOrt == yaziliNotuOrt) &&
            (identical(other.sozluNotuOrt, sozluNotuOrt) ||
                other.sozluNotuOrt == sozluNotuOrt) &&
            (identical(other.genelNotOrt, genelNotOrt) ||
                other.genelNotOrt == genelNotOrt) &&
            (identical(other.harfKodu, harfKodu) ||
                other.harfKodu == harfKodu));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, sinavTarihi, sonuc,
      yaziliNotuOrt, sozluNotuOrt, genelNotOrt, harfKodu);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$YeterlilikBilgisiModelImplCopyWith<_$YeterlilikBilgisiModelImpl>
      get copyWith => __$$YeterlilikBilgisiModelImplCopyWithImpl<
          _$YeterlilikBilgisiModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$YeterlilikBilgisiModelImplToJson(
      this,
    );
  }
}

abstract class _YeterlilikBilgisiModel implements YeterlilikBilgisiModel {
  const factory _YeterlilikBilgisiModel(
          {@JsonKey(name: 'sinav_tarihi') final String sinavTarihi,
          @JsonKey(name: 'sonuc') final String sonuc,
          @JsonKey(name: 'yazili_notu_ort') final String yaziliNotuOrt,
          @JsonKey(name: 'sozlu_notu_ort') final String sozluNotuOrt,
          @JsonKey(name: 'genel_not_ort') final String genelNotOrt,
          @JsonKey(name: 'harf_kodu') final String harfKodu}) =
      _$YeterlilikBilgisiModelImpl;

  factory _YeterlilikBilgisiModel.fromJson(Map<String, dynamic> json) =
      _$YeterlilikBilgisiModelImpl.fromJson;

  @override
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi;
  @override
  @JsonKey(name: 'sonuc')
  String get sonuc;
  @override
  @JsonKey(name: 'yazili_notu_ort')
  String get yaziliNotuOrt;
  @override
  @JsonKey(name: 'sozlu_notu_ort')
  String get sozluNotuOrt;
  @override
  @JsonKey(name: 'genel_not_ort')
  String get genelNotOrt;
  @override
  @JsonKey(name: 'harf_kodu')
  String get harfKodu;
  @override
  @JsonKey(ignore: true)
  _$$YeterlilikBilgisiModelImplCopyWith<_$YeterlilikBilgisiModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ProjeBilgisiModel _$ProjeBilgisiModelFromJson(Map<String, dynamic> json) {
  return _ProjeBilgisiModel.fromJson(json);
}

/// @nodoc
mixin _$ProjeBilgisiModel {
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'konu')
  String get konu => throw _privateConstructorUsedError;
  @JsonKey(name: 'baslama_tarihi')
  String get baslamaTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'bitirme_tarihi')
  String get bitirmeTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProjeBilgisiModelCopyWith<ProjeBilgisiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjeBilgisiModelCopyWith<$Res> {
  factory $ProjeBilgisiModelCopyWith(
          ProjeBilgisiModel value, $Res Function(ProjeBilgisiModel) then) =
      _$ProjeBilgisiModelCopyWithImpl<$Res, ProjeBilgisiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'konu') String konu,
      @JsonKey(name: 'baslama_tarihi') String baslamaTarihi,
      @JsonKey(name: 'bitirme_tarihi') String bitirmeTarihi,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$ProjeBilgisiModelCopyWithImpl<$Res, $Val extends ProjeBilgisiModel>
    implements $ProjeBilgisiModelCopyWith<$Res> {
  _$ProjeBilgisiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? konu = null,
    Object? baslamaTarihi = null,
    Object? bitirmeTarihi = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      konu: null == konu
          ? _value.konu
          : konu // ignore: cast_nullable_to_non_nullable
              as String,
      baslamaTarihi: null == baslamaTarihi
          ? _value.baslamaTarihi
          : baslamaTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      bitirmeTarihi: null == bitirmeTarihi
          ? _value.bitirmeTarihi
          : bitirmeTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProjeBilgisiModelImplCopyWith<$Res>
    implements $ProjeBilgisiModelCopyWith<$Res> {
  factory _$$ProjeBilgisiModelImplCopyWith(_$ProjeBilgisiModelImpl value,
          $Res Function(_$ProjeBilgisiModelImpl) then) =
      __$$ProjeBilgisiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'konu') String konu,
      @JsonKey(name: 'baslama_tarihi') String baslamaTarihi,
      @JsonKey(name: 'bitirme_tarihi') String bitirmeTarihi,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$ProjeBilgisiModelImplCopyWithImpl<$Res>
    extends _$ProjeBilgisiModelCopyWithImpl<$Res, _$ProjeBilgisiModelImpl>
    implements _$$ProjeBilgisiModelImplCopyWith<$Res> {
  __$$ProjeBilgisiModelImplCopyWithImpl(_$ProjeBilgisiModelImpl _value,
      $Res Function(_$ProjeBilgisiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? konu = null,
    Object? baslamaTarihi = null,
    Object? bitirmeTarihi = null,
    Object? aciklama = null,
  }) {
    return _then(_$ProjeBilgisiModelImpl(
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      konu: null == konu
          ? _value.konu
          : konu // ignore: cast_nullable_to_non_nullable
              as String,
      baslamaTarihi: null == baslamaTarihi
          ? _value.baslamaTarihi
          : baslamaTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      bitirmeTarihi: null == bitirmeTarihi
          ? _value.bitirmeTarihi
          : bitirmeTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProjeBilgisiModelImpl implements _ProjeBilgisiModel {
  const _$ProjeBilgisiModelImpl(
      {@JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'konu') this.konu = '',
      @JsonKey(name: 'baslama_tarihi') this.baslamaTarihi = '',
      @JsonKey(name: 'bitirme_tarihi') this.bitirmeTarihi = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$ProjeBilgisiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjeBilgisiModelImplFromJson(json);

  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'konu')
  final String konu;
  @override
  @JsonKey(name: 'baslama_tarihi')
  final String baslamaTarihi;
  @override
  @JsonKey(name: 'bitirme_tarihi')
  final String bitirmeTarihi;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'ProjeBilgisiModel(ogretimYili: $ogretimYili, donemi: $donemi, konu: $konu, baslamaTarihi: $baslamaTarihi, bitirmeTarihi: $bitirmeTarihi, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjeBilgisiModelImpl &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.konu, konu) || other.konu == konu) &&
            (identical(other.baslamaTarihi, baslamaTarihi) ||
                other.baslamaTarihi == baslamaTarihi) &&
            (identical(other.bitirmeTarihi, bitirmeTarihi) ||
                other.bitirmeTarihi == bitirmeTarihi) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, ogretimYili, donemi, konu,
      baslamaTarihi, bitirmeTarihi, aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjeBilgisiModelImplCopyWith<_$ProjeBilgisiModelImpl> get copyWith =>
      __$$ProjeBilgisiModelImplCopyWithImpl<_$ProjeBilgisiModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjeBilgisiModelImplToJson(
      this,
    );
  }
}

abstract class _ProjeBilgisiModel implements ProjeBilgisiModel {
  const factory _ProjeBilgisiModel(
          {@JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'konu') final String konu,
          @JsonKey(name: 'baslama_tarihi') final String baslamaTarihi,
          @JsonKey(name: 'bitirme_tarihi') final String bitirmeTarihi,
          @JsonKey(name: 'aciklama') final String aciklama}) =
      _$ProjeBilgisiModelImpl;

  factory _ProjeBilgisiModel.fromJson(Map<String, dynamic> json) =
      _$ProjeBilgisiModelImpl.fromJson;

  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'konu')
  String get konu;
  @override
  @JsonKey(name: 'baslama_tarihi')
  String get baslamaTarihi;
  @override
  @JsonKey(name: 'bitirme_tarihi')
  String get bitirmeTarihi;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$ProjeBilgisiModelImplCopyWith<_$ProjeBilgisiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TezBilgisiModel _$TezBilgisiModelFromJson(Map<String, dynamic> json) {
  return _TezBilgisiModel.fromJson(json);
}

/// @nodoc
mixin _$TezBilgisiModel {
  @JsonKey(name: 'tez_konusu')
  String get tezKonusu => throw _privateConstructorUsedError;
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'tarih')
  String get tarih => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TezBilgisiModelCopyWith<TezBilgisiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TezBilgisiModelCopyWith<$Res> {
  factory $TezBilgisiModelCopyWith(
          TezBilgisiModel value, $Res Function(TezBilgisiModel) then) =
      _$TezBilgisiModelCopyWithImpl<$Res, TezBilgisiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'tez_konusu') String tezKonusu,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$TezBilgisiModelCopyWithImpl<$Res, $Val extends TezBilgisiModel>
    implements $TezBilgisiModelCopyWith<$Res> {
  _$TezBilgisiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tezKonusu = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? tarih = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      tezKonusu: null == tezKonusu
          ? _value.tezKonusu
          : tezKonusu // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TezBilgisiModelImplCopyWith<$Res>
    implements $TezBilgisiModelCopyWith<$Res> {
  factory _$$TezBilgisiModelImplCopyWith(_$TezBilgisiModelImpl value,
          $Res Function(_$TezBilgisiModelImpl) then) =
      __$$TezBilgisiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'tez_konusu') String tezKonusu,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$TezBilgisiModelImplCopyWithImpl<$Res>
    extends _$TezBilgisiModelCopyWithImpl<$Res, _$TezBilgisiModelImpl>
    implements _$$TezBilgisiModelImplCopyWith<$Res> {
  __$$TezBilgisiModelImplCopyWithImpl(
      _$TezBilgisiModelImpl _value, $Res Function(_$TezBilgisiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tezKonusu = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? tarih = null,
    Object? aciklama = null,
  }) {
    return _then(_$TezBilgisiModelImpl(
      tezKonusu: null == tezKonusu
          ? _value.tezKonusu
          : tezKonusu // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TezBilgisiModelImpl implements _TezBilgisiModel {
  const _$TezBilgisiModelImpl(
      {@JsonKey(name: 'tez_konusu') this.tezKonusu = '',
      @JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'tarih') this.tarih = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$TezBilgisiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TezBilgisiModelImplFromJson(json);

  @override
  @JsonKey(name: 'tez_konusu')
  final String tezKonusu;
  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'tarih')
  final String tarih;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'TezBilgisiModel(tezKonusu: $tezKonusu, ogretimYili: $ogretimYili, donemi: $donemi, tarih: $tarih, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TezBilgisiModelImpl &&
            (identical(other.tezKonusu, tezKonusu) ||
                other.tezKonusu == tezKonusu) &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.tarih, tarih) || other.tarih == tarih) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, tezKonusu, ogretimYili, donemi, tarih, aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TezBilgisiModelImplCopyWith<_$TezBilgisiModelImpl> get copyWith =>
      __$$TezBilgisiModelImplCopyWithImpl<_$TezBilgisiModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TezBilgisiModelImplToJson(
      this,
    );
  }
}

abstract class _TezBilgisiModel implements TezBilgisiModel {
  const factory _TezBilgisiModel(
          {@JsonKey(name: 'tez_konusu') final String tezKonusu,
          @JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'tarih') final String tarih,
          @JsonKey(name: 'aciklama') final String aciklama}) =
      _$TezBilgisiModelImpl;

  factory _TezBilgisiModel.fromJson(Map<String, dynamic> json) =
      _$TezBilgisiModelImpl.fromJson;

  @override
  @JsonKey(name: 'tez_konusu')
  String get tezKonusu;
  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'tarih')
  String get tarih;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$TezBilgisiModelImplCopyWith<_$TezBilgisiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ArastirmaRaporuModel _$ArastirmaRaporuModelFromJson(Map<String, dynamic> json) {
  return _ArastirmaRaporuModel.fromJson(json);
}

/// @nodoc
mixin _$ArastirmaRaporuModel {
  @JsonKey(name: 'konusu')
  String get konusu => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'tarih')
  String get tarih => throw _privateConstructorUsedError;
  @JsonKey(name: 'basari_notu')
  String get basariNotu => throw _privateConstructorUsedError;
  @JsonKey(name: 'sonuc')
  String get sonuc => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ArastirmaRaporuModelCopyWith<ArastirmaRaporuModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ArastirmaRaporuModelCopyWith<$Res> {
  factory $ArastirmaRaporuModelCopyWith(ArastirmaRaporuModel value,
          $Res Function(ArastirmaRaporuModel) then) =
      _$ArastirmaRaporuModelCopyWithImpl<$Res, ArastirmaRaporuModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'konusu') String konusu,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'basari_notu') String basariNotu,
      @JsonKey(name: 'sonuc') String sonuc});
}

/// @nodoc
class _$ArastirmaRaporuModelCopyWithImpl<$Res,
        $Val extends ArastirmaRaporuModel>
    implements $ArastirmaRaporuModelCopyWith<$Res> {
  _$ArastirmaRaporuModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? konusu = null,
    Object? donemi = null,
    Object? tarih = null,
    Object? basariNotu = null,
    Object? sonuc = null,
  }) {
    return _then(_value.copyWith(
      konusu: null == konusu
          ? _value.konusu
          : konusu // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      basariNotu: null == basariNotu
          ? _value.basariNotu
          : basariNotu // ignore: cast_nullable_to_non_nullable
              as String,
      sonuc: null == sonuc
          ? _value.sonuc
          : sonuc // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ArastirmaRaporuModelImplCopyWith<$Res>
    implements $ArastirmaRaporuModelCopyWith<$Res> {
  factory _$$ArastirmaRaporuModelImplCopyWith(_$ArastirmaRaporuModelImpl value,
          $Res Function(_$ArastirmaRaporuModelImpl) then) =
      __$$ArastirmaRaporuModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'konusu') String konusu,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'tarih') String tarih,
      @JsonKey(name: 'basari_notu') String basariNotu,
      @JsonKey(name: 'sonuc') String sonuc});
}

/// @nodoc
class __$$ArastirmaRaporuModelImplCopyWithImpl<$Res>
    extends _$ArastirmaRaporuModelCopyWithImpl<$Res, _$ArastirmaRaporuModelImpl>
    implements _$$ArastirmaRaporuModelImplCopyWith<$Res> {
  __$$ArastirmaRaporuModelImplCopyWithImpl(_$ArastirmaRaporuModelImpl _value,
      $Res Function(_$ArastirmaRaporuModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? konusu = null,
    Object? donemi = null,
    Object? tarih = null,
    Object? basariNotu = null,
    Object? sonuc = null,
  }) {
    return _then(_$ArastirmaRaporuModelImpl(
      konusu: null == konusu
          ? _value.konusu
          : konusu // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      tarih: null == tarih
          ? _value.tarih
          : tarih // ignore: cast_nullable_to_non_nullable
              as String,
      basariNotu: null == basariNotu
          ? _value.basariNotu
          : basariNotu // ignore: cast_nullable_to_non_nullable
              as String,
      sonuc: null == sonuc
          ? _value.sonuc
          : sonuc // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ArastirmaRaporuModelImpl implements _ArastirmaRaporuModel {
  const _$ArastirmaRaporuModelImpl(
      {@JsonKey(name: 'konusu') this.konusu = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'tarih') this.tarih = '',
      @JsonKey(name: 'basari_notu') this.basariNotu = '',
      @JsonKey(name: 'sonuc') this.sonuc = ''});

  factory _$ArastirmaRaporuModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ArastirmaRaporuModelImplFromJson(json);

  @override
  @JsonKey(name: 'konusu')
  final String konusu;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'tarih')
  final String tarih;
  @override
  @JsonKey(name: 'basari_notu')
  final String basariNotu;
  @override
  @JsonKey(name: 'sonuc')
  final String sonuc;

  @override
  String toString() {
    return 'ArastirmaRaporuModel(konusu: $konusu, donemi: $donemi, tarih: $tarih, basariNotu: $basariNotu, sonuc: $sonuc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ArastirmaRaporuModelImpl &&
            (identical(other.konusu, konusu) || other.konusu == konusu) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.tarih, tarih) || other.tarih == tarih) &&
            (identical(other.basariNotu, basariNotu) ||
                other.basariNotu == basariNotu) &&
            (identical(other.sonuc, sonuc) || other.sonuc == sonuc));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, konusu, donemi, tarih, basariNotu, sonuc);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ArastirmaRaporuModelImplCopyWith<_$ArastirmaRaporuModelImpl>
      get copyWith =>
          __$$ArastirmaRaporuModelImplCopyWithImpl<_$ArastirmaRaporuModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ArastirmaRaporuModelImplToJson(
      this,
    );
  }
}

abstract class _ArastirmaRaporuModel implements ArastirmaRaporuModel {
  const factory _ArastirmaRaporuModel(
      {@JsonKey(name: 'konusu') final String konusu,
      @JsonKey(name: 'donemi') final String donemi,
      @JsonKey(name: 'tarih') final String tarih,
      @JsonKey(name: 'basari_notu') final String basariNotu,
      @JsonKey(name: 'sonuc') final String sonuc}) = _$ArastirmaRaporuModelImpl;

  factory _ArastirmaRaporuModel.fromJson(Map<String, dynamic> json) =
      _$ArastirmaRaporuModelImpl.fromJson;

  @override
  @JsonKey(name: 'konusu')
  String get konusu;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'tarih')
  String get tarih;
  @override
  @JsonKey(name: 'basari_notu')
  String get basariNotu;
  @override
  @JsonKey(name: 'sonuc')
  String get sonuc;
  @override
  @JsonKey(ignore: true)
  _$$ArastirmaRaporuModelImplCopyWith<_$ArastirmaRaporuModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TezIzlemeSinaviModel _$TezIzlemeSinaviModelFromJson(Map<String, dynamic> json) {
  return _TezIzlemeSinaviModel.fromJson(json);
}

/// @nodoc
mixin _$TezIzlemeSinaviModel {
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'sonuc')
  String get sonuc => throw _privateConstructorUsedError;
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'aciklama')
  String get aciklama => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TezIzlemeSinaviModelCopyWith<TezIzlemeSinaviModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TezIzlemeSinaviModelCopyWith<$Res> {
  factory $TezIzlemeSinaviModelCopyWith(TezIzlemeSinaviModel value,
          $Res Function(TezIzlemeSinaviModel) then) =
      _$TezIzlemeSinaviModelCopyWithImpl<$Res, TezIzlemeSinaviModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'sonuc') String sonuc,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class _$TezIzlemeSinaviModelCopyWithImpl<$Res,
        $Val extends TezIzlemeSinaviModel>
    implements $TezIzlemeSinaviModelCopyWith<$Res> {
  _$TezIzlemeSinaviModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sinavTarihi = null,
    Object? sonuc = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? aciklama = null,
  }) {
    return _then(_value.copyWith(
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      sonuc: null == sonuc
          ? _value.sonuc
          : sonuc // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TezIzlemeSinaviModelImplCopyWith<$Res>
    implements $TezIzlemeSinaviModelCopyWith<$Res> {
  factory _$$TezIzlemeSinaviModelImplCopyWith(_$TezIzlemeSinaviModelImpl value,
          $Res Function(_$TezIzlemeSinaviModelImpl) then) =
      __$$TezIzlemeSinaviModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'sonuc') String sonuc,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'aciklama') String aciklama});
}

/// @nodoc
class __$$TezIzlemeSinaviModelImplCopyWithImpl<$Res>
    extends _$TezIzlemeSinaviModelCopyWithImpl<$Res, _$TezIzlemeSinaviModelImpl>
    implements _$$TezIzlemeSinaviModelImplCopyWith<$Res> {
  __$$TezIzlemeSinaviModelImplCopyWithImpl(_$TezIzlemeSinaviModelImpl _value,
      $Res Function(_$TezIzlemeSinaviModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sinavTarihi = null,
    Object? sonuc = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? aciklama = null,
  }) {
    return _then(_$TezIzlemeSinaviModelImpl(
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      sonuc: null == sonuc
          ? _value.sonuc
          : sonuc // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      aciklama: null == aciklama
          ? _value.aciklama
          : aciklama // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TezIzlemeSinaviModelImpl implements _TezIzlemeSinaviModel {
  const _$TezIzlemeSinaviModelImpl(
      {@JsonKey(name: 'sinav_tarihi') this.sinavTarihi = '',
      @JsonKey(name: 'sonuc') this.sonuc = '',
      @JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'aciklama') this.aciklama = ''});

  factory _$TezIzlemeSinaviModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TezIzlemeSinaviModelImplFromJson(json);

  @override
  @JsonKey(name: 'sinav_tarihi')
  final String sinavTarihi;
  @override
  @JsonKey(name: 'sonuc')
  final String sonuc;
  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'aciklama')
  final String aciklama;

  @override
  String toString() {
    return 'TezIzlemeSinaviModel(sinavTarihi: $sinavTarihi, sonuc: $sonuc, ogretimYili: $ogretimYili, donemi: $donemi, aciklama: $aciklama)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TezIzlemeSinaviModelImpl &&
            (identical(other.sinavTarihi, sinavTarihi) ||
                other.sinavTarihi == sinavTarihi) &&
            (identical(other.sonuc, sonuc) || other.sonuc == sonuc) &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.aciklama, aciklama) ||
                other.aciklama == aciklama));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, sinavTarihi, sonuc, ogretimYili, donemi, aciklama);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TezIzlemeSinaviModelImplCopyWith<_$TezIzlemeSinaviModelImpl>
      get copyWith =>
          __$$TezIzlemeSinaviModelImplCopyWithImpl<_$TezIzlemeSinaviModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TezIzlemeSinaviModelImplToJson(
      this,
    );
  }
}

abstract class _TezIzlemeSinaviModel implements TezIzlemeSinaviModel {
  const factory _TezIzlemeSinaviModel(
          {@JsonKey(name: 'sinav_tarihi') final String sinavTarihi,
          @JsonKey(name: 'sonuc') final String sonuc,
          @JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'aciklama') final String aciklama}) =
      _$TezIzlemeSinaviModelImpl;

  factory _TezIzlemeSinaviModel.fromJson(Map<String, dynamic> json) =
      _$TezIzlemeSinaviModelImpl.fromJson;

  @override
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi;
  @override
  @JsonKey(name: 'sonuc')
  String get sonuc;
  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'aciklama')
  String get aciklama;
  @override
  @JsonKey(ignore: true)
  _$$TezIzlemeSinaviModelImplCopyWith<_$TezIzlemeSinaviModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TezSavunmaSinaviModel _$TezSavunmaSinaviModelFromJson(
    Map<String, dynamic> json) {
  return _TezSavunmaSinaviModel.fromJson(json);
}

/// @nodoc
mixin _$TezSavunmaSinaviModel {
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili => throw _privateConstructorUsedError;
  @JsonKey(name: 'donemi')
  String get donemi => throw _privateConstructorUsedError;
  @JsonKey(name: 'durumu')
  String get durumu => throw _privateConstructorUsedError;
  @JsonKey(name: 'mezuniyet_tarihi')
  String get mezuniyetTarihi => throw _privateConstructorUsedError;
  @JsonKey(name: 'tezin_adi')
  String get tezinAdi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TezSavunmaSinaviModelCopyWith<TezSavunmaSinaviModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TezSavunmaSinaviModelCopyWith<$Res> {
  factory $TezSavunmaSinaviModelCopyWith(TezSavunmaSinaviModel value,
          $Res Function(TezSavunmaSinaviModel) then) =
      _$TezSavunmaSinaviModelCopyWithImpl<$Res, TezSavunmaSinaviModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'durumu') String durumu,
      @JsonKey(name: 'mezuniyet_tarihi') String mezuniyetTarihi,
      @JsonKey(name: 'tezin_adi') String tezinAdi});
}

/// @nodoc
class _$TezSavunmaSinaviModelCopyWithImpl<$Res,
        $Val extends TezSavunmaSinaviModel>
    implements $TezSavunmaSinaviModelCopyWith<$Res> {
  _$TezSavunmaSinaviModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sinavTarihi = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? durumu = null,
    Object? mezuniyetTarihi = null,
    Object? tezinAdi = null,
  }) {
    return _then(_value.copyWith(
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      durumu: null == durumu
          ? _value.durumu
          : durumu // ignore: cast_nullable_to_non_nullable
              as String,
      mezuniyetTarihi: null == mezuniyetTarihi
          ? _value.mezuniyetTarihi
          : mezuniyetTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      tezinAdi: null == tezinAdi
          ? _value.tezinAdi
          : tezinAdi // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TezSavunmaSinaviModelImplCopyWith<$Res>
    implements $TezSavunmaSinaviModelCopyWith<$Res> {
  factory _$$TezSavunmaSinaviModelImplCopyWith(
          _$TezSavunmaSinaviModelImpl value,
          $Res Function(_$TezSavunmaSinaviModelImpl) then) =
      __$$TezSavunmaSinaviModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'sinav_tarihi') String sinavTarihi,
      @JsonKey(name: 'ogretim_yili') String ogretimYili,
      @JsonKey(name: 'donemi') String donemi,
      @JsonKey(name: 'durumu') String durumu,
      @JsonKey(name: 'mezuniyet_tarihi') String mezuniyetTarihi,
      @JsonKey(name: 'tezin_adi') String tezinAdi});
}

/// @nodoc
class __$$TezSavunmaSinaviModelImplCopyWithImpl<$Res>
    extends _$TezSavunmaSinaviModelCopyWithImpl<$Res,
        _$TezSavunmaSinaviModelImpl>
    implements _$$TezSavunmaSinaviModelImplCopyWith<$Res> {
  __$$TezSavunmaSinaviModelImplCopyWithImpl(_$TezSavunmaSinaviModelImpl _value,
      $Res Function(_$TezSavunmaSinaviModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sinavTarihi = null,
    Object? ogretimYili = null,
    Object? donemi = null,
    Object? durumu = null,
    Object? mezuniyetTarihi = null,
    Object? tezinAdi = null,
  }) {
    return _then(_$TezSavunmaSinaviModelImpl(
      sinavTarihi: null == sinavTarihi
          ? _value.sinavTarihi
          : sinavTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      ogretimYili: null == ogretimYili
          ? _value.ogretimYili
          : ogretimYili // ignore: cast_nullable_to_non_nullable
              as String,
      donemi: null == donemi
          ? _value.donemi
          : donemi // ignore: cast_nullable_to_non_nullable
              as String,
      durumu: null == durumu
          ? _value.durumu
          : durumu // ignore: cast_nullable_to_non_nullable
              as String,
      mezuniyetTarihi: null == mezuniyetTarihi
          ? _value.mezuniyetTarihi
          : mezuniyetTarihi // ignore: cast_nullable_to_non_nullable
              as String,
      tezinAdi: null == tezinAdi
          ? _value.tezinAdi
          : tezinAdi // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TezSavunmaSinaviModelImpl implements _TezSavunmaSinaviModel {
  const _$TezSavunmaSinaviModelImpl(
      {@JsonKey(name: 'sinav_tarihi') this.sinavTarihi = '',
      @JsonKey(name: 'ogretim_yili') this.ogretimYili = '',
      @JsonKey(name: 'donemi') this.donemi = '',
      @JsonKey(name: 'durumu') this.durumu = '',
      @JsonKey(name: 'mezuniyet_tarihi') this.mezuniyetTarihi = '',
      @JsonKey(name: 'tezin_adi') this.tezinAdi = ''});

  factory _$TezSavunmaSinaviModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TezSavunmaSinaviModelImplFromJson(json);

  @override
  @JsonKey(name: 'sinav_tarihi')
  final String sinavTarihi;
  @override
  @JsonKey(name: 'ogretim_yili')
  final String ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  final String donemi;
  @override
  @JsonKey(name: 'durumu')
  final String durumu;
  @override
  @JsonKey(name: 'mezuniyet_tarihi')
  final String mezuniyetTarihi;
  @override
  @JsonKey(name: 'tezin_adi')
  final String tezinAdi;

  @override
  String toString() {
    return 'TezSavunmaSinaviModel(sinavTarihi: $sinavTarihi, ogretimYili: $ogretimYili, donemi: $donemi, durumu: $durumu, mezuniyetTarihi: $mezuniyetTarihi, tezinAdi: $tezinAdi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TezSavunmaSinaviModelImpl &&
            (identical(other.sinavTarihi, sinavTarihi) ||
                other.sinavTarihi == sinavTarihi) &&
            (identical(other.ogretimYili, ogretimYili) ||
                other.ogretimYili == ogretimYili) &&
            (identical(other.donemi, donemi) || other.donemi == donemi) &&
            (identical(other.durumu, durumu) || other.durumu == durumu) &&
            (identical(other.mezuniyetTarihi, mezuniyetTarihi) ||
                other.mezuniyetTarihi == mezuniyetTarihi) &&
            (identical(other.tezinAdi, tezinAdi) ||
                other.tezinAdi == tezinAdi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, sinavTarihi, ogretimYili, donemi,
      durumu, mezuniyetTarihi, tezinAdi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TezSavunmaSinaviModelImplCopyWith<_$TezSavunmaSinaviModelImpl>
      get copyWith => __$$TezSavunmaSinaviModelImplCopyWithImpl<
          _$TezSavunmaSinaviModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TezSavunmaSinaviModelImplToJson(
      this,
    );
  }
}

abstract class _TezSavunmaSinaviModel implements TezSavunmaSinaviModel {
  const factory _TezSavunmaSinaviModel(
          {@JsonKey(name: 'sinav_tarihi') final String sinavTarihi,
          @JsonKey(name: 'ogretim_yili') final String ogretimYili,
          @JsonKey(name: 'donemi') final String donemi,
          @JsonKey(name: 'durumu') final String durumu,
          @JsonKey(name: 'mezuniyet_tarihi') final String mezuniyetTarihi,
          @JsonKey(name: 'tezin_adi') final String tezinAdi}) =
      _$TezSavunmaSinaviModelImpl;

  factory _TezSavunmaSinaviModel.fromJson(Map<String, dynamic> json) =
      _$TezSavunmaSinaviModelImpl.fromJson;

  @override
  @JsonKey(name: 'sinav_tarihi')
  String get sinavTarihi;
  @override
  @JsonKey(name: 'ogretim_yili')
  String get ogretimYili;
  @override
  @JsonKey(name: 'donemi')
  String get donemi;
  @override
  @JsonKey(name: 'durumu')
  String get durumu;
  @override
  @JsonKey(name: 'mezuniyet_tarihi')
  String get mezuniyetTarihi;
  @override
  @JsonKey(name: 'tezin_adi')
  String get tezinAdi;
  @override
  @JsonKey(ignore: true)
  _$$TezSavunmaSinaviModelImplCopyWith<_$TezSavunmaSinaviModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
