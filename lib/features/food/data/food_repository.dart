import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/food_menu.dart';

part 'food_repository.g.dart';

@Riverpod(keepAlive: true)
FoodRepository foodRepository(FoodRepositoryRef ref) {
  return FoodRepository();
}

class FoodRepository {
  Future<FoodMenu?> getDailyMenu() async {
    // Simulating network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return FoodMenu.mock();
  }

  FoodMenu? getCachedMenuOnly() {
    // For now, mock data is instant
    return FoodMenu.mock();
  }
}
