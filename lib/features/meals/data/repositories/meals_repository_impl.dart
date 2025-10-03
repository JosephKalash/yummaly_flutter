import 'package:injectable/injectable.dart';
import '../../../../core/data/repository_helper.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../../core/services/network_service.dart';
import '../../domain/models/meal_model.dart';
import '../../domain/repositories/meals_repository.dart';
import '../datasources/meals_remote_datasource.dart';

@Injectable(as: IMealsRepository)
class MealsRepositoryImpl implements IMealsRepository {
  final IMealsRemoteDataSource _remoteDataSource;
  final NetworkService _networkService;

  MealsRepositoryImpl(
    this._remoteDataSource,
    this._networkService,
  );

  @override
  FutureEither<List<MealModel>> getMeals({
    MealFilters? filters,
    int page = 1,
    int limit = 20,
  }) async {
    return sendRequest<List<MealModel>>(
      () => _remoteDataSource.getMeals(
        filters: filters,
        page: page,
        limit: limit,
      ),
      networkService: _networkService,
    );
  }

  @override
  FutureEither<List<RestaurantModel>> getRestaurants({
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    return sendRequest<List<RestaurantModel>>(
      () => _remoteDataSource.getRestaurants(
        search: search,
        page: page,
        limit: limit,
      ),
      networkService: _networkService,
    );
  }

  @override
  FutureEither<MealModel> getMealById(String id) async {
    return sendRequest<MealModel>(
      () => _remoteDataSource.getMealById(id),
      networkService: _networkService,
    );
  }

  @override
  FutureEither<RestaurantModel> getRestaurantById(String id) async {
    return sendRequest<RestaurantModel>(
      () => _remoteDataSource.getRestaurantById(id),
      networkService: _networkService,
    );
  }

  @override
  FutureEither<List<MealModel>> getMealsByRestaurant(String restaurantId) async {
    return sendRequest<List<MealModel>>(
      () => _remoteDataSource.getMealsByRestaurant(restaurantId),
      networkService: _networkService,
    );
  }
}