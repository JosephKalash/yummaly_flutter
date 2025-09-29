// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MealModelImpl _$$MealModelImplFromJson(Map<String, dynamic> json) =>
    _$MealModelImpl(
      id: json['id'] as String,
      restaurantId: json['restaurantId'] as String,
      restaurant: json['restaurant'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      price: (json['price'] as num).toDouble(),
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      ingredients: (json['ingredients'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      spiceLevel: json['spiceLevel'] as String? ?? 'moderate',
      prepTime: (json['prepTime'] as num?)?.toInt() ?? 30,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.5,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      isAvailable: json['isAvailable'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$MealModelImplToJson(_$MealModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'restaurantId': instance.restaurantId,
      'restaurant': instance.restaurant,
      'name': instance.name,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'price': instance.price,
      'originalPrice': instance.originalPrice,
      'tags': instance.tags,
      'ingredients': instance.ingredients,
      'spiceLevel': instance.spiceLevel,
      'prepTime': instance.prepTime,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'isAvailable': instance.isAvailable,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$RestaurantModelImpl _$$RestaurantModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RestaurantModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['image'] as String? ?? '',
      cuisine: json['cuisine'] as String,
      rating: (json['rating'] as num).toDouble(),
      deliveryTime: json['deliveryTime'] as String,
      deliveryFee: (json['deliveryFee'] as num).toDouble(),
      minimumOrder: (json['minimumOrder'] as num).toDouble(),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      description: json['description'] as String? ?? '',
      isActive: json['isActive'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$RestaurantModelImplToJson(
        _$RestaurantModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.imageUrl,
      'cuisine': instance.cuisine,
      'rating': instance.rating,
      'deliveryTime': instance.deliveryTime,
      'deliveryFee': instance.deliveryFee,
      'minimumOrder': instance.minimumOrder,
      'tags': instance.tags,
      'description': instance.description,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$MealFiltersImpl _$$MealFiltersImplFromJson(Map<String, dynamic> json) =>
    _$MealFiltersImpl(
      cuisine: json['cuisine'] as String?,
      restaurant: json['restaurant'] as String?,
      maxPrice: (json['maxPrice'] as num?)?.toDouble(),
      minPrice: (json['minPrice'] as num?)?.toDouble(),
      spiceLevel: json['spiceLevel'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      searchTerm: json['searchTerm'] as String?,
      sortBy: json['sortBy'] as String? ?? 'name',
      sortOrder: json['sortOrder'] as String? ?? 'asc',
    );

Map<String, dynamic> _$$MealFiltersImplToJson(_$MealFiltersImpl instance) =>
    <String, dynamic>{
      'cuisine': instance.cuisine,
      'restaurant': instance.restaurant,
      'maxPrice': instance.maxPrice,
      'minPrice': instance.minPrice,
      'spiceLevel': instance.spiceLevel,
      'tags': instance.tags,
      'searchTerm': instance.searchTerm,
      'sortBy': instance.sortBy,
      'sortOrder': instance.sortOrder,
    };

_$RestaurantFiltersImpl _$$RestaurantFiltersImplFromJson(
        Map<String, dynamic> json) =>
    _$RestaurantFiltersImpl(
      cuisine: json['cuisine'] as String?,
      search: json['search'] as String?,
      minRating: (json['minRating'] as num?)?.toDouble(),
      maxDeliveryFee: (json['maxDeliveryFee'] as num?)?.toDouble(),
      minMinimumOrder: (json['minMinimumOrder'] as num?)?.toDouble(),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      sortBy: json['sortBy'] as String? ?? 'name',
      sortOrder: json['sortOrder'] as String? ?? 'asc',
    );

Map<String, dynamic> _$$RestaurantFiltersImplToJson(
        _$RestaurantFiltersImpl instance) =>
    <String, dynamic>{
      'cuisine': instance.cuisine,
      'search': instance.search,
      'minRating': instance.minRating,
      'maxDeliveryFee': instance.maxDeliveryFee,
      'minMinimumOrder': instance.minMinimumOrder,
      'tags': instance.tags,
      'sortBy': instance.sortBy,
      'sortOrder': instance.sortOrder,
    };
