import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../../core/logical/errors/failures.dart';
import '../../../../core/services/network_service.dart';
import '../../domain/models/meal_model.dart';

abstract class IMealsRemoteDataSource {
  Future<List<MealModel>> getMeals({
    MealFilters? filters,
    int page = 1,
    int limit = 20,
  });

  Future<List<RestaurantModel>> getRestaurants({
    String? search,
    int page = 1,
    int limit = 20,
  });

  Future<MealModel> getMealById(String id);
  Future<RestaurantModel> getRestaurantById(String id);
  Future<List<MealModel>> getMealsByRestaurant(String restaurantId);
}

@Injectable(as: IMealsRemoteDataSource)
class MealsRemoteDataSource implements IMealsRemoteDataSource {
  final NetworkService _networkService;

  MealsRemoteDataSource(this._networkService);

  @override
  Future<List<MealModel>> getMeals({
    MealFilters? filters,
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
        if (filters.restaurant != null) queryParams['restaurant'] = filters.restaurant;
        if (filters.maxPrice != null) queryParams['maxPrice'] = filters.maxPrice;
        if (filters.minPrice != null) queryParams['minPrice'] = filters.minPrice;
        if (filters.spiceLevel != null) queryParams['spiceLevel'] = filters.spiceLevel;
        if (filters.searchTerm != null) queryParams['search'] = filters.searchTerm;
        if (filters.sortBy != null) queryParams['sortBy'] = filters.sortBy;
        if (filters.sortOrder != null) queryParams['sortOrder'] = filters.sortOrder;
        if (filters.tags != null && filters.tags!.isNotEmpty) {
          queryParams['tags'] = filters.tags!.join(',');
        }
      }

      final response = await _networkService.dio.get(
        '/meals',
        queryParameters: queryParams,
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to get meals');
      }

      final paginatedData = apiResponse.data!;
      final mealsData = paginatedData['data'] as List<dynamic>;

      return mealsData
          .map((json) => MealModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Failed to get meals',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }

  @override
  Future<List<RestaurantModel>> getRestaurants({
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
      };

      if (search != null) queryParams['search'] = search;

      final response = await _networkService.dio.get(
        '/restaurants',
        queryParameters: queryParams,
      );

      final apiResponse = ApiResponse<List<dynamic>>.fromJson(
        response.data,
        (data) => data as List<dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to get restaurants');
      }

      return apiResponse.data!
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
  Future<MealModel> getMealById(String id) async {
    try {
      final response = await _networkService.dio.get('/meals/$id');

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to get meal');
      }

      return MealModel.fromJson(apiResponse.data!);
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Failed to get meal',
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

  @override
  Future<List<MealModel>> getMealsByRestaurant(String restaurantId) async {
    try {
      final response = await _networkService.dio.get(
        '/restaurants/$restaurantId/meals',
      );

      final apiResponse = ApiResponse<List<dynamic>>.fromJson(
        response.data,
        (data) => data as List<dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to get restaurant meals');
      }

      return apiResponse.data!
          .map((json) => MealModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Failed to get restaurant meals',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }
}