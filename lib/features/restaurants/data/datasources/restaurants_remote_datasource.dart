import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../../core/logical/errors/failures.dart';
import '../../../../core/services/network_service.dart';
import '../../../meals/domain/models/meal_model.dart';

abstract class IRestaurantsRemoteDataSource {
  Future<List<RestaurantModel>> getRestaurants({
    RestaurantFilters? filters,
    int page = 1,
    int limit = 20,
  });

  Future<RestaurantModel> getRestaurantById(String id);
}

@Injectable(as: IRestaurantsRemoteDataSource)
class RestaurantsRemoteDataSource implements IRestaurantsRemoteDataSource {
  final NetworkService _networkService;

  RestaurantsRemoteDataSource(this._networkService);

  @override
  Future<List<RestaurantModel>> getRestaurants({
    RestaurantFilters? filters,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
      };

      if (filters != null) {
        if (filters.cuisine != null) queryParams['cuisine'] = filters.cuisine;
        if (filters.search != null) queryParams['search'] = filters.search;
        if (filters.minRating != null) queryParams['minRating'] = filters.minRating;
        if (filters.maxDeliveryFee != null) queryParams['maxDeliveryFee'] = filters.maxDeliveryFee;
        if (filters.minMinimumOrder != null) queryParams['minMinimumOrder'] = filters.minMinimumOrder;
        if (filters.sortBy != null) queryParams['sortBy'] = filters.sortBy;
        if (filters.sortOrder != null) queryParams['sortOrder'] = filters.sortOrder;
        if (filters.tags != null && filters.tags!.isNotEmpty) {
          queryParams['tags'] = filters.tags!.join(',');
        }
      }

      final response = await _networkService.dio.get(
        '/restaurants',
        queryParameters: queryParams,
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to get restaurants');
      }

      final paginatedData = apiResponse.data!;
      final restaurantsData = paginatedData['data'] as List<dynamic>;

      return restaurantsData
          .map((json) => RestaurantModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Failed to get restaurants',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }

  @override
  Future<RestaurantModel> getRestaurantById(String id) async {
    try {
      final response = await _networkService.dio.get('/restaurants/$id');

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to get restaurant');
      }

      return RestaurantModel.fromJson(apiResponse.data!);
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Failed to get restaurant',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }
}