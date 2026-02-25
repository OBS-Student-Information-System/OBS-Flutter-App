import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/app_logger.dart';
import '../../data/repositories/student_file_repository.dart';
import '../../domain/entities/student_file_entity.dart';

part 'student_file_controller.g.dart';

// ---------------------------------------------------------------------------
// UI presentation model – the Screen knows nothing beyond this class.
// ---------------------------------------------------------------------------

/// Represents a single menu tile in the Student File hub screen.
class StudentFileMenuUiItem {
  final IconData icon;
  final String title;
  final bool isList;
  final bool isEmpty;

  /// [GenelBilgilerEntity] when [isList] is false.
  /// [List<dynamic>] (a list of typed entities) when [isList] is true.
  final Object data;

  const StudentFileMenuUiItem({
    required this.icon,
    required this.title,
    required this.isList,
    required this.isEmpty,
    required this.data,
  });
}

// ---------------------------------------------------------------------------
// Controller
// ---------------------------------------------------------------------------

@riverpod
class StudentFileController extends _$StudentFileController {
  StreamSubscription<StudentFileEntity>? _subscription;

  @override
  FutureOr<List<StudentFileMenuUiItem>> build() {
    final repo = ref.watch(studentFileRepositoryProvider);
    _subscription?.cancel();

    final completer = Completer<List<StudentFileMenuUiItem>>();

    _subscription = repo.getStudentFileStream().listen(
      (entity) {
        final items = _toUiItems(entity);
        state = AsyncData(items);
        if (!completer.isCompleted) completer.complete(items);
      },
      onError: (Object e, StackTrace st) {
        AppLogger.e(
          LogTag.ui,
          'StudentFileController stream error',
          error: e,
          stackTrace: st,
        );
        if (!state.hasValue) state = AsyncError(e, st);
        if (!completer.isCompleted) completer.completeError(e, st);
      },
    );

    ref.onDispose(() => _subscription?.cancel());
    return completer.future;
  }

  /// Pull-to-refresh – re-subscribes to the stream.
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// Clears local Hive cache and performs a full network fetch.
  /// Useful during development or if data gets corrupted.
  Future<void> clearCacheAndRefresh() async {
    final repo = ref.read(studentFileRepositoryProvider);
    await repo.clearCache();
    await refresh();
  }

  // -------------------------------------------------------------------------
  // Entity → UI mapping (lives here, NOT in the Screen)
  // -------------------------------------------------------------------------

  List<StudentFileMenuUiItem> _toUiItems(StudentFileEntity entity) {
    return [
      _single(
        icon: Icons.person_outline,
        titleKey: entity,
        title: 'Genel Bilgiler',
        data: entity.genelBilgiler,
      ),
      _list(
        icon: Icons.school_outlined,
        title: 'Eğitim Bilgileri',
        items: entity.egitimBilgileri,
      ),
      _list(
        icon: Icons.gavel_outlined,
        title: 'Ceza Bilgileri',
        items: entity.cezaBilgileri,
      ),
      _list(
        icon: Icons.language_outlined,
        title: 'Hazırlık Durumu',
        items: entity.hazirlikDurumu,
      ),
      _list(
        icon: Icons.receipt_long_outlined,
        title: 'Burs ve Belgeler',
        items: entity.bursVeBelgeler,
      ),
      _list(
        icon: Icons.groups_outlined,
        title: 'Kulüp/Topluluk Etkinlikleri',
        items: entity.kulupToplulukEtk,
      ),
      _list(
        icon: Icons.star_border_outlined,
        title: 'Diğer Bilgiler ve Etkinlikler',
        items: entity.digerBilgilerEtk,
      ),
      _list(
        icon: Icons.pause_circle_outline,
        title: 'Kayıt Dondurma',
        items: entity.kayitDondurma,
      ),
      _list(
        icon: Icons.emoji_events_outlined,
        title: 'Onur / Yüksek Onur',
        items: entity.onurYuksekOnur,
      ),
      _list(
        icon: Icons.domain_verification_outlined,
        title: 'Yönetim Kurulu Kararları',
        items: entity.yonetimKuruluKarar,
      ),
      _list(
        icon: Icons.co_present_outlined,
        title: 'Seminer Bilgileri',
        items: entity.seminerBilgileri,
      ),
      _list(
        icon: Icons.fact_check_outlined,
        title: 'Yeterlilik Bilgileri',
        items: entity.yeterlilikBilgileri,
      ),
      _list(
        icon: Icons.lightbulb_outline,
        title: 'Proje Bilgileri',
        items: entity.projeBilgileri,
      ),
      _list(
        icon: Icons.menu_book_outlined,
        title: 'Tez Bilgileri',
        items: entity.tezBilgileri,
      ),
      _list(
        icon: Icons.find_in_page_outlined,
        title: 'Araştırma Raporları',
        items: entity.arastirmaRaporlari,
      ),
      _list(
        icon: Icons.plagiarism_outlined,
        title: 'Tez İzleme Sınavları',
        items: entity.tezIzlemeSinavlari,
      ),
      _list(
        icon: Icons.gavel_outlined,
        title: 'Tez Savunma Sınavları',
        items: entity.tezSavunmaSinavlari,
      ),
    ];
  }

  /// Converts [GenelBilgilerEntity] to a display-ready map via its own
  /// toDisplayMap() method. Keeps controller decoupled from field knowledge.
  Map<String, dynamic> _genelBilgilerToMap(GenelBilgilerEntity e) =>
      e.toDisplayMap();

  /// Converts any entity that exposes toDisplayMap() to a renderable map.
  /// All StudentFile entity types implement toDisplayMap() — safe to call
  /// via dynamic dispatch here since the detail screen only needs Strings.
  Map<String, dynamic> _entityToMap(dynamic entity) {
    // ignore: avoid_dynamic_calls
    return entity.toDisplayMap() as Map<String, dynamic>;
  }

  StudentFileMenuUiItem _single({
    required IconData icon,
    required String title,
    required Object titleKey,
    required GenelBilgilerEntity data,
  }) {
    return StudentFileMenuUiItem(
      icon: icon,
      title: title,
      isList: false,
      isEmpty: false,
      data: _genelBilgilerToMap(data),
    );
  }

  StudentFileMenuUiItem _list({
    required IconData icon,
    required String title,
    required List<dynamic> items,
  }) {
    // Convert each entity to Map<String, dynamic> so the detail screen can
    // render key-value rows without knowing the concrete entity type.
    final mappedItems = items.map(_entityToMap).toList();
    return StudentFileMenuUiItem(
      icon: icon,
      title: title,
      isList: true,
      isEmpty: items.isEmpty,
      data: mappedItems,
    );
  }
}
