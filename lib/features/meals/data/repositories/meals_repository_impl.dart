import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../../core/logical/errors/failures.dart';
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
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final meals = await _remoteDataSource.getMeals(
        filters: filters,
        page: page,
        limit: limit,
      );
      return Right(meals);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<List<RestaurantModel>> getRestaurants({
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final restaurants = await _remoteDataSource.getRestaurants(
        search: search,
        page: page,
        limit: limit,
      );
      return Right(restaurants);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<MealModel> getMealById(String id) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final meal = await _remoteDataSource.getMealById(id);
      return Right(meal);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<RestaurantModel> getRestaurantById(String id) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final restaurant = await _remoteDataSource.getRestaurantById(id);
      return Right(restaurant);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<List<MealModel>> getMealsByRestaurant(String restaurantId) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final meals = await _remoteDataSource.getMealsByRestaurant(restaurantId);
      return Right(meals);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}