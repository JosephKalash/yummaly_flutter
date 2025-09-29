import '../../../../core/logical/abstract/models.dart';
import '../models/meal_model.dart';

abstract class IMealsRepository {
  FutureEither<List<MealModel>> getMeals({
    MealFilters? filters,
    int page = 1,
    int limit = 20,
  });

  FutureEither<List<RestaurantModel>> getRestaurants({
    String? search,
    int page = 1,
    int limit = 20,
  });

  FutureEither<MealModel> getMealById(String id);
  FutureEither<RestaurantModel> getRestaurantById(String id);
  FutureEither<List<MealModel>> getMealsByRestaurant(String restaurantId);
}