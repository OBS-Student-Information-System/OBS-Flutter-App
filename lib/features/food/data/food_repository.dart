import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/config/tenant_config_provider.dart';
import '../../../core/network/network_service.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/food_menu.dart';
import 'datasources/food_remote_datasource.dart';

part 'food_repository.g.dart';

@Riverpod(keepAlive: true)
Future<FoodRepository> foodRepository(FoodRepositoryRef ref) async {
  final config = await ref.watch(tenantConfigProvider.future);
  final networkService = await ref.watch(networkServiceProvider.future);
  final remoteDataSource = FoodRemoteDataSource(networkService.client);
  return FoodRepository(config, remoteDataSource);
}

class FoodRepository {
  final TenantConfig _config;
  final FoodRemoteDataSource _remoteDataSource;

  FoodRepository(this._config, this._remoteDataSource);

  Future<FoodMenu?> getDailyMenu() async {
    // 1. Check if module is enabled and has URL
    final foodConfig = _config.modules['food'];
    if (foodConfig == null || !foodConfig.enabled) return null;

    final menuUrl = foodConfig.settings['menu_url'] as String?;
    if (menuUrl != null && menuUrl.isNotEmpty) {
      try {
        return await _remoteDataSource.fetchDailyMenu(menuUrl);
      } catch (e, st) {
        AppLogger.e(LogTag.food, 'Failed to fetch daily menu',
            error: e, stackTrace: st);
        return null;
      }
    }

    // No URL configured
    return null;
  }

  FoodMenu? getCachedMenuOnly() {
    // TODO: Implement Hive cache lookup
    return null;
  }
}
