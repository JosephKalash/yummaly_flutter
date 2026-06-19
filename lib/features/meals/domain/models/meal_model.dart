import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/logical/abstract/models.dart';

part 'meal_model.freezed.dart';
part 'meal_model.g.dart';

@freezed
class MealModel extends BaseModel with _$MealModel {
  const factory MealModel({
    required String id,
    required String restaurantId,
    required String restaurant,
    required String name,
    required String description,
    required String imageUrl,
    required double price,
    double? originalPrice,
    @Default([]) List<String> tags,
    @Default([]) List<String> ingredients,
    @Default('moderate') String spiceLevel,
    @Default(30) int prepTime,
    @Default(4.5) double rating,
    @Default(0) int reviewCount,
    @Default(true) bool isAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _MealModel;

  factory MealModel.fromJson(Map<String, dynamic> json) => _$MealModelFromJson(json);
}

@freezed
class RestaurantModel extends BaseModel with _$RestaurantModel {
  const factory RestaurantModel({
    required String id,
    required String name,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'image') @Default('') String imageUrl,
    required String cuisine,
    required double rating,
    required String deliveryTime,
    required double deliveryFee,
    required double minimumOrder,
    @Default([]) List<String> tags,
    @Default('') String description,
    @Default(true) bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RestaurantModel;

  factory RestaurantModel.fromJson(Map<String, dynamic> json) => _$RestaurantModelFromJson(json);
}

@freezed
class MealFilters with _$MealFilters {
  const factory MealFilters({
    String? cuisine,
    String? restaurant,
    double? maxPrice,
    double? minPrice,
    String? spiceLevel,
    List<String>? tags,
    String? searchTerm,
    @Default('name') String sortBy,
    @Default('asc') String sortOrder,
  }) = _MealFilters;

  factory MealFilters.fromJson(Map<String, dynamic> json) => _$MealFiltersFromJson(json);
}

@freezed
class RestaurantFilters with _$RestaurantFilters {
  const factory RestaurantFilters({
    String? cuisine,
    String? search,
    double? minRating,
    double? maxDeliveryFee,
    double? minMinimumOrder,
    List<String>? tags,
    @Default('name') String sortBy,
    @Default('asc') String sortOrder,
  }) = _RestaurantFilters;

  factory RestaurantFilters.fromJson(Map<String, dynamic> json) => _$RestaurantFiltersFromJson(json);
}
