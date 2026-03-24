import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/constants/storage_constants.dart';
import '../domain/home_module_id.dart';

part 'favorite_modules_provider.g.dart';

const List<HomeModuleId> kDefaultFavoriteModules = <HomeModuleId>[
  HomeModuleId.schedule,
  HomeModuleId.transcript,
  HomeModuleId.examCalendar,
];

@Riverpod(keepAlive: true)
class FavoriteModules extends _$FavoriteModules {
  @override
  List<HomeModuleId> build() {
    final box = Hive.box(StorageConstants.boxSettings);
    final raw = box.get(StorageConstants.keyFavoriteModules);

    if (raw is List) {
      final parsed = raw
          .whereType<String>()
          .map(parseHomeModuleId)
          .whereType<HomeModuleId>()
          .toList();

      final sanitized = _sanitize(parsed);
      if (sanitized.isNotEmpty) return sanitized;
    }

    return _sanitize(kDefaultFavoriteModules);
  }

  Future<void> setFavorites(List<HomeModuleId> ids) async {
    final sanitized = _sanitize(ids);
    state = sanitized;

    final box = Hive.box(StorageConstants.boxSettings);
    await box.put(
      StorageConstants.keyFavoriteModules,
      sanitized.map((e) => e.value).toList(),
    );
  }

  bool isSelected(HomeModuleId id) => state.contains(id);

  List<HomeModuleId> _sanitize(List<HomeModuleId> ids) {
    final seen = <HomeModuleId>{};
    final out = <HomeModuleId>[];
    for (final id in ids) {
      if (seen.add(id)) out.add(id);
    }
    return out;
  }
}
