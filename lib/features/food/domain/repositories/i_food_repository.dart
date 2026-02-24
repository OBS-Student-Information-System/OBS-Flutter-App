import '../food_menu.dart';

/// Abstract interface for the Food Repository
abstract interface class IFoodRepository {
  /// Fetches the daily food menu from the backend.
  Future<FoodMenu?> getDailyMenu();

  /// Gets cached food menu from local storage.
  FoodMenu? getCachedMenuOnly();
}
