import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../../core/logical/errors/failures.dart';
import '../../../../core/services/network_service.dart';
import '../../../meals/domain/models/meal_model.dart';
import '../../domain/repositories/restaurants_repository.dart';
import '../datasources/restaurants_remote_datasource.dart';

@Injectable(as: IRestaurantsRepository)
class RestaurantsRepositoryImpl implements IRestaurantsRepository {
  final IRestaurantsRemoteDataSource _remoteDataSource;
  final NetworkService _networkService;

  RestaurantsRepositoryImpl(
    this._remoteDataSource,
    this._networkService,
  );

  @override
  FutureEither<List<RestaurantModel>> getRestaurants({
    RestaurantFilters? filters,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final restaurants = await _remoteDataSource.getRestaurants(
        filters: filters,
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
}