import 'package:injectable/injectable.dart';
import '../../../../core/data/repository_helper.dart';
import '../../../../core/logical/abstract/models.dart';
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
    return sendRequest<List<RestaurantModel>>(
      () => _remoteDataSource.getRestaurants(
        filters: filters,
        page: page,
        limit: limit,
      ),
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
}