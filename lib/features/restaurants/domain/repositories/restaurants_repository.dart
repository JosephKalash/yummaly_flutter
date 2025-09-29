import 'package:dartz/dartz.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../meals/domain/models/meal_model.dart';

abstract class IRestaurantsRepository {
  FutureEither<List<RestaurantModel>> getRestaurants({
    RestaurantFilters? filters,
    int page = 1,
    int limit = 20,
  });

  FutureEither<RestaurantModel> getRestaurantById(String id);
}