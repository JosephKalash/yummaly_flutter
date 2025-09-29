// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MealModel _$MealModelFromJson(Map<String, dynamic> json) {
  return _MealModel.fromJson(json);
}

/// @nodoc
mixin _$MealModel {
  String get id => throw _privateConstructorUsedError;
  String get restaurantId => throw _privateConstructorUsedError;
  String get restaurant => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get imageUrl => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  double? get originalPrice => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  List<String> get ingredients => throw _privateConstructorUsedError;
  String get spiceLevel => throw _privateConstructorUsedError;
  int get prepTime => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  int get reviewCount => throw _privateConstructorUsedError;
  bool get isAvailable => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this MealModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealModelCopyWith<MealModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealModelCopyWith<$Res> {
  factory $MealModelCopyWith(MealModel value, $Res Function(MealModel) then) =
      _$MealModelCopyWithImpl<$Res, MealModel>;
  @useResult
  $Res call(
      {String id,
      String restaurantId,
      String restaurant,
      String name,
      String description,
      String imageUrl,
      double price,
      double? originalPrice,
      List<String> tags,
      List<String> ingredients,
      String spiceLevel,
      int prepTime,
      double rating,
      int reviewCount,
      bool isAvailable,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$MealModelCopyWithImpl<$Res, $Val extends MealModel>
    implements $MealModelCopyWith<$Res> {
  _$MealModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? restaurantId = null,
    Object? restaurant = null,
    Object? name = null,
    Object? description = null,
    Object? imageUrl = null,
    Object? price = null,
    Object? originalPrice = freezed,
    Object? tags = null,
    Object? ingredients = null,
    Object? spiceLevel = null,
    Object? prepTime = null,
    Object? rating = null,
    Object? reviewCount = null,
    Object? isAvailable = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      restaurantId: null == restaurantId
          ? _value.restaurantId
          : restaurantId // ignore: cast_nullable_to_non_nullable
              as String,
      restaurant: null == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      originalPrice: freezed == originalPrice
          ? _value.originalPrice
          : originalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      ingredients: null == ingredients
          ? _value.ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<String>,
      spiceLevel: null == spiceLevel
          ? _value.spiceLevel
          : spiceLevel // ignore: cast_nullable_to_non_nullable
              as String,
      prepTime: null == prepTime
          ? _value.prepTime
          : prepTime // ignore: cast_nullable_to_non_nullable
              as int,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      reviewCount: null == reviewCount
          ? _value.reviewCount
          : reviewCount // ignore: cast_nullable_to_non_nullable
              as int,
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MealModelImplCopyWith<$Res>
    implements $MealModelCopyWith<$Res> {
  factory _$$MealModelImplCopyWith(
          _$MealModelImpl value, $Res Function(_$MealModelImpl) then) =
      __$$MealModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String restaurantId,
      String restaurant,
      String name,
      String description,
      String imageUrl,
      double price,
      double? originalPrice,
      List<String> tags,
      List<String> ingredients,
      String spiceLevel,
      int prepTime,
      double rating,
      int reviewCount,
      bool isAvailable,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$MealModelImplCopyWithImpl<$Res>
    extends _$MealModelCopyWithImpl<$Res, _$MealModelImpl>
    implements _$$MealModelImplCopyWith<$Res> {
  __$$MealModelImplCopyWithImpl(
      _$MealModelImpl _value, $Res Function(_$MealModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? restaurantId = null,
    Object? restaurant = null,
    Object? name = null,
    Object? description = null,
    Object? imageUrl = null,
    Object? price = null,
    Object? originalPrice = freezed,
    Object? tags = null,
    Object? ingredients = null,
    Object? spiceLevel = null,
    Object? prepTime = null,
    Object? rating = null,
    Object? reviewCount = null,
    Object? isAvailable = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$MealModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      restaurantId: null == restaurantId
          ? _value.restaurantId
          : restaurantId // ignore: cast_nullable_to_non_nullable
              as String,
      restaurant: null == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      originalPrice: freezed == originalPrice
          ? _value.originalPrice
          : originalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      ingredients: null == ingredients
          ? _value._ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<String>,
      spiceLevel: null == spiceLevel
          ? _value.spiceLevel
          : spiceLevel // ignore: cast_nullable_to_non_nullable
              as String,
      prepTime: null == prepTime
          ? _value.prepTime
          : prepTime // ignore: cast_nullable_to_non_nullable
              as int,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      reviewCount: null == reviewCount
          ? _value.reviewCount
          : reviewCount // ignore: cast_nullable_to_non_nullable
              as int,
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MealModelImpl implements _MealModel {
  const _$MealModelImpl(
      {required this.id,
      required this.restaurantId,
      required this.restaurant,
      required this.name,
      required this.description,
      required this.imageUrl,
      required this.price,
      this.originalPrice,
      final List<String> tags = const [],
      final List<String> ingredients = const [],
      this.spiceLevel = 'moderate',
      this.prepTime = 30,
      this.rating = 4.5,
      this.reviewCount = 0,
      this.isAvailable = true,
      this.createdAt,
      this.updatedAt})
      : _tags = tags,
        _ingredients = ingredients;

  factory _$MealModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealModelImplFromJson(json);

  @override
  final String id;
  @override
  final String restaurantId;
  @override
  final String restaurant;
  @override
  final String name;
  @override
  final String description;
  @override
  final String imageUrl;
  @override
  final double price;
  @override
  final double? originalPrice;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  final List<String> _ingredients;
  @override
  @JsonKey()
  List<String> get ingredients {
    if (_ingredients is EqualUnmodifiableListView) return _ingredients;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ingredients);
  }

  @override
  @JsonKey()
  final String spiceLevel;
  @override
  @JsonKey()
  final int prepTime;
  @override
  @JsonKey()
  final double rating;
  @override
  @JsonKey()
  final int reviewCount;
  @override
  @JsonKey()
  final bool isAvailable;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MealModel(id: $id, restaurantId: $restaurantId, restaurant: $restaurant, name: $name, description: $description, imageUrl: $imageUrl, price: $price, originalPrice: $originalPrice, tags: $tags, ingredients: $ingredients, spiceLevel: $spiceLevel, prepTime: $prepTime, rating: $rating, reviewCount: $reviewCount, isAvailable: $isAvailable, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.restaurantId, restaurantId) ||
                other.restaurantId == restaurantId) &&
            (identical(other.restaurant, restaurant) ||
                other.restaurant == restaurant) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.originalPrice, originalPrice) ||
                other.originalPrice == originalPrice) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality()
                .equals(other._ingredients, _ingredients) &&
            (identical(other.spiceLevel, spiceLevel) ||
                other.spiceLevel == spiceLevel) &&
            (identical(other.prepTime, prepTime) ||
                other.prepTime == prepTime) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.reviewCount, reviewCount) ||
                other.reviewCount == reviewCount) &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      restaurantId,
      restaurant,
      name,
      description,
      imageUrl,
      price,
      originalPrice,
      const DeepCollectionEquality().hash(_tags),
      const DeepCollectionEquality().hash(_ingredients),
      spiceLevel,
      prepTime,
      rating,
      reviewCount,
      isAvailable,
      createdAt,
      updatedAt);

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealModelImplCopyWith<_$MealModelImpl> get copyWith =>
      __$$MealModelImplCopyWithImpl<_$MealModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealModelImplToJson(
      this,
    );
  }
}

abstract class _MealModel implements MealModel {
  const factory _MealModel(
      {required final String id,
      required final String restaurantId,
      required final String restaurant,
      required final String name,
      required final String description,
      required final String imageUrl,
      required final double price,
      final double? originalPrice,
      final List<String> tags,
      final List<String> ingredients,
      final String spiceLevel,
      final int prepTime,
      final double rating,
      final int reviewCount,
      final bool isAvailable,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$MealModelImpl;

  factory _MealModel.fromJson(Map<String, dynamic> json) =
      _$MealModelImpl.fromJson;

  @override
  String get id;
  @override
  String get restaurantId;
  @override
  String get restaurant;
  @override
  String get name;
  @override
  String get description;
  @override
  String get imageUrl;
  @override
  double get price;
  @override
  double? get originalPrice;
  @override
  List<String> get tags;
  @override
  List<String> get ingredients;
  @override
  String get spiceLevel;
  @override
  int get prepTime;
  @override
  double get rating;
  @override
  int get reviewCount;
  @override
  bool get isAvailable;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealModelImplCopyWith<_$MealModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RestaurantModel _$RestaurantModelFromJson(Map<String, dynamic> json) {
  return _RestaurantModel.fromJson(json);
}

/// @nodoc
mixin _$RestaurantModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'image')
  String get imageUrl => throw _privateConstructorUsedError;
  String get cuisine => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  String get deliveryTime => throw _privateConstructorUsedError;
  double get deliveryFee => throw _privateConstructorUsedError;
  double get minimumOrder => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this RestaurantModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RestaurantModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RestaurantModelCopyWith<RestaurantModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantModelCopyWith<$Res> {
  factory $RestaurantModelCopyWith(
          RestaurantModel value, $Res Function(RestaurantModel) then) =
      _$RestaurantModelCopyWithImpl<$Res, RestaurantModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'image') String imageUrl,
      String cuisine,
      double rating,
      String deliveryTime,
      double deliveryFee,
      double minimumOrder,
      List<String> tags,
      String description,
      bool isActive,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$RestaurantModelCopyWithImpl<$Res, $Val extends RestaurantModel>
    implements $RestaurantModelCopyWith<$Res> {
  _$RestaurantModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RestaurantModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = null,
    Object? cuisine = null,
    Object? rating = null,
    Object? deliveryTime = null,
    Object? deliveryFee = null,
    Object? minimumOrder = null,
    Object? tags = null,
    Object? description = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      cuisine: null == cuisine
          ? _value.cuisine
          : cuisine // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      deliveryTime: null == deliveryTime
          ? _value.deliveryTime
          : deliveryTime // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryFee: null == deliveryFee
          ? _value.deliveryFee
          : deliveryFee // ignore: cast_nullable_to_non_nullable
              as double,
      minimumOrder: null == minimumOrder
          ? _value.minimumOrder
          : minimumOrder // ignore: cast_nullable_to_non_nullable
              as double,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RestaurantModelImplCopyWith<$Res>
    implements $RestaurantModelCopyWith<$Res> {
  factory _$$RestaurantModelImplCopyWith(_$RestaurantModelImpl value,
          $Res Function(_$RestaurantModelImpl) then) =
      __$$RestaurantModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'image') String imageUrl,
      String cuisine,
      double rating,
      String deliveryTime,
      double deliveryFee,
      double minimumOrder,
      List<String> tags,
      String description,
      bool isActive,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$RestaurantModelImplCopyWithImpl<$Res>
    extends _$RestaurantModelCopyWithImpl<$Res, _$RestaurantModelImpl>
    implements _$$RestaurantModelImplCopyWith<$Res> {
  __$$RestaurantModelImplCopyWithImpl(
      _$RestaurantModelImpl _value, $Res Function(_$RestaurantModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RestaurantModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? imageUrl = null,
    Object? cuisine = null,
    Object? rating = null,
    Object? deliveryTime = null,
    Object? deliveryFee = null,
    Object? minimumOrder = null,
    Object? tags = null,
    Object? description = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$RestaurantModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      cuisine: null == cuisine
          ? _value.cuisine
          : cuisine // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      deliveryTime: null == deliveryTime
          ? _value.deliveryTime
          : deliveryTime // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryFee: null == deliveryFee
          ? _value.deliveryFee
          : deliveryFee // ignore: cast_nullable_to_non_nullable
              as double,
      minimumOrder: null == minimumOrder
          ? _value.minimumOrder
          : minimumOrder // ignore: cast_nullable_to_non_nullable
              as double,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RestaurantModelImpl implements _RestaurantModel {
  const _$RestaurantModelImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'image') this.imageUrl = '',
      required this.cuisine,
      required this.rating,
      required this.deliveryTime,
      required this.deliveryFee,
      required this.minimumOrder,
      final List<String> tags = const [],
      this.description = '',
      this.isActive = true,
      this.createdAt,
      this.updatedAt})
      : _tags = tags;

  factory _$RestaurantModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'image')
  final String imageUrl;
  @override
  final String cuisine;
  @override
  final double rating;
  @override
  final String deliveryTime;
  @override
  final double deliveryFee;
  @override
  final double minimumOrder;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'RestaurantModel(id: $id, name: $name, imageUrl: $imageUrl, cuisine: $cuisine, rating: $rating, deliveryTime: $deliveryTime, deliveryFee: $deliveryFee, minimumOrder: $minimumOrder, tags: $tags, description: $description, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.cuisine, cuisine) || other.cuisine == cuisine) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.deliveryTime, deliveryTime) ||
                other.deliveryTime == deliveryTime) &&
            (identical(other.deliveryFee, deliveryFee) ||
                other.deliveryFee == deliveryFee) &&
            (identical(other.minimumOrder, minimumOrder) ||
                other.minimumOrder == minimumOrder) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      imageUrl,
      cuisine,
      rating,
      deliveryTime,
      deliveryFee,
      minimumOrder,
      const DeepCollectionEquality().hash(_tags),
      description,
      isActive,
      createdAt,
      updatedAt);

  /// Create a copy of RestaurantModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantModelImplCopyWith<_$RestaurantModelImpl> get copyWith =>
      __$$RestaurantModelImplCopyWithImpl<_$RestaurantModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RestaurantModelImplToJson(
      this,
    );
  }
}

abstract class _RestaurantModel implements RestaurantModel {
  const factory _RestaurantModel(
      {required final String id,
      required final String name,
      @JsonKey(name: 'image') final String imageUrl,
      required final String cuisine,
      required final double rating,
      required final String deliveryTime,
      required final double deliveryFee,
      required final double minimumOrder,
      final List<String> tags,
      final String description,
      final bool isActive,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$RestaurantModelImpl;

  factory _RestaurantModel.fromJson(Map<String, dynamic> json) =
      _$RestaurantModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'image')
  String get imageUrl;
  @override
  String get cuisine;
  @override
  double get rating;
  @override
  String get deliveryTime;
  @override
  double get deliveryFee;
  @override
  double get minimumOrder;
  @override
  List<String> get tags;
  @override
  String get description;
  @override
  bool get isActive;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of RestaurantModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RestaurantModelImplCopyWith<_$RestaurantModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MealFilters _$MealFiltersFromJson(Map<String, dynamic> json) {
  return _MealFilters.fromJson(json);
}

/// @nodoc
mixin _$MealFilters {
  String? get cuisine => throw _privateConstructorUsedError;
  String? get restaurant => throw _privateConstructorUsedError;
  double? get maxPrice => throw _privateConstructorUsedError;
  double? get minPrice => throw _privateConstructorUsedError;
  String? get spiceLevel => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;
  String? get searchTerm => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  String get sortOrder => throw _privateConstructorUsedError;

  /// Serializes this MealFilters to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealFiltersCopyWith<MealFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealFiltersCopyWith<$Res> {
  factory $MealFiltersCopyWith(
          MealFilters value, $Res Function(MealFilters) then) =
      _$MealFiltersCopyWithImpl<$Res, MealFilters>;
  @useResult
  $Res call(
      {String? cuisine,
      String? restaurant,
      double? maxPrice,
      double? minPrice,
      String? spiceLevel,
      List<String>? tags,
      String? searchTerm,
      String sortBy,
      String sortOrder});
}

/// @nodoc
class _$MealFiltersCopyWithImpl<$Res, $Val extends MealFilters>
    implements $MealFiltersCopyWith<$Res> {
  _$MealFiltersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cuisine = freezed,
    Object? restaurant = freezed,
    Object? maxPrice = freezed,
    Object? minPrice = freezed,
    Object? spiceLevel = freezed,
    Object? tags = freezed,
    Object? searchTerm = freezed,
    Object? sortBy = null,
    Object? sortOrder = null,
  }) {
    return _then(_value.copyWith(
      cuisine: freezed == cuisine
          ? _value.cuisine
          : cuisine // ignore: cast_nullable_to_non_nullable
              as String?,
      restaurant: freezed == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as String?,
      maxPrice: freezed == maxPrice
          ? _value.maxPrice
          : maxPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      minPrice: freezed == minPrice
          ? _value.minPrice
          : minPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      spiceLevel: freezed == spiceLevel
          ? _value.spiceLevel
          : spiceLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: freezed == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      searchTerm: freezed == searchTerm
          ? _value.searchTerm
          : searchTerm // ignore: cast_nullable_to_non_nullable
              as String?,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MealFiltersImplCopyWith<$Res>
    implements $MealFiltersCopyWith<$Res> {
  factory _$$MealFiltersImplCopyWith(
          _$MealFiltersImpl value, $Res Function(_$MealFiltersImpl) then) =
      __$$MealFiltersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? cuisine,
      String? restaurant,
      double? maxPrice,
      double? minPrice,
      String? spiceLevel,
      List<String>? tags,
      String? searchTerm,
      String sortBy,
      String sortOrder});
}

/// @nodoc
class __$$MealFiltersImplCopyWithImpl<$Res>
    extends _$MealFiltersCopyWithImpl<$Res, _$MealFiltersImpl>
    implements _$$MealFiltersImplCopyWith<$Res> {
  __$$MealFiltersImplCopyWithImpl(
      _$MealFiltersImpl _value, $Res Function(_$MealFiltersImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cuisine = freezed,
    Object? restaurant = freezed,
    Object? maxPrice = freezed,
    Object? minPrice = freezed,
    Object? spiceLevel = freezed,
    Object? tags = freezed,
    Object? searchTerm = freezed,
    Object? sortBy = null,
    Object? sortOrder = null,
  }) {
    return _then(_$MealFiltersImpl(
      cuisine: freezed == cuisine
          ? _value.cuisine
          : cuisine // ignore: cast_nullable_to_non_nullable
              as String?,
      restaurant: freezed == restaurant
          ? _value.restaurant
          : restaurant // ignore: cast_nullable_to_non_nullable
              as String?,
      maxPrice: freezed == maxPrice
          ? _value.maxPrice
          : maxPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      minPrice: freezed == minPrice
          ? _value.minPrice
          : minPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      spiceLevel: freezed == spiceLevel
          ? _value.spiceLevel
          : spiceLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: freezed == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      searchTerm: freezed == searchTerm
          ? _value.searchTerm
          : searchTerm // ignore: cast_nullable_to_non_nullable
              as String?,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MealFiltersImpl implements _MealFilters {
  const _$MealFiltersImpl(
      {this.cuisine,
      this.restaurant,
      this.maxPrice,
      this.minPrice,
      this.spiceLevel,
      final List<String>? tags,
      this.searchTerm,
      this.sortBy = 'name',
      this.sortOrder = 'asc'})
      : _tags = tags;

  factory _$MealFiltersImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealFiltersImplFromJson(json);

  @override
  final String? cuisine;
  @override
  final String? restaurant;
  @override
  final double? maxPrice;
  @override
  final double? minPrice;
  @override
  final String? spiceLevel;
  final List<String>? _tags;
  @override
  List<String>? get tags {
    final value = _tags;
    if (value == null) return null;
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? searchTerm;
  @override
  @JsonKey()
  final String sortBy;
  @override
  @JsonKey()
  final String sortOrder;

  @override
  String toString() {
    return 'MealFilters(cuisine: $cuisine, restaurant: $restaurant, maxPrice: $maxPrice, minPrice: $minPrice, spiceLevel: $spiceLevel, tags: $tags, searchTerm: $searchTerm, sortBy: $sortBy, sortOrder: $sortOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealFiltersImpl &&
            (identical(other.cuisine, cuisine) || other.cuisine == cuisine) &&
            (identical(other.restaurant, restaurant) ||
                other.restaurant == restaurant) &&
            (identical(other.maxPrice, maxPrice) ||
                other.maxPrice == maxPrice) &&
            (identical(other.minPrice, minPrice) ||
                other.minPrice == minPrice) &&
            (identical(other.spiceLevel, spiceLevel) ||
                other.spiceLevel == spiceLevel) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.searchTerm, searchTerm) ||
                other.searchTerm == searchTerm) &&
            (identical(other.sortBy, sortBy) || other.sortBy == sortBy) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      cuisine,
      restaurant,
      maxPrice,
      minPrice,
      spiceLevel,
      const DeepCollectionEquality().hash(_tags),
      searchTerm,
      sortBy,
      sortOrder);

  /// Create a copy of MealFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealFiltersImplCopyWith<_$MealFiltersImpl> get copyWith =>
      __$$MealFiltersImplCopyWithImpl<_$MealFiltersImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealFiltersImplToJson(
      this,
    );
  }
}

abstract class _MealFilters implements MealFilters {
  const factory _MealFilters(
      {final String? cuisine,
      final String? restaurant,
      final double? maxPrice,
      final double? minPrice,
      final String? spiceLevel,
      final List<String>? tags,
      final String? searchTerm,
      final String sortBy,
      final String sortOrder}) = _$MealFiltersImpl;

  factory _MealFilters.fromJson(Map<String, dynamic> json) =
      _$MealFiltersImpl.fromJson;

  @override
  String? get cuisine;
  @override
  String? get restaurant;
  @override
  double? get maxPrice;
  @override
  double? get minPrice;
  @override
  String? get spiceLevel;
  @override
  List<String>? get tags;
  @override
  String? get searchTerm;
  @override
  String get sortBy;
  @override
  String get sortOrder;

  /// Create a copy of MealFilters
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealFiltersImplCopyWith<_$MealFiltersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RestaurantFilters _$RestaurantFiltersFromJson(Map<String, dynamic> json) {
  return _RestaurantFilters.fromJson(json);
}

/// @nodoc
mixin _$RestaurantFilters {
  String? get cuisine => throw _privateConstructorUsedError;
  String? get search => throw _privateConstructorUsedError;
  double? get minRating => throw _privateConstructorUsedError;
  double? get maxDeliveryFee => throw _privateConstructorUsedError;
  double? get minMinimumOrder => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  String get sortOrder => throw _privateConstructorUsedError;

  /// Serializes this RestaurantFilters to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RestaurantFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RestaurantFiltersCopyWith<RestaurantFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantFiltersCopyWith<$Res> {
  factory $RestaurantFiltersCopyWith(
          RestaurantFilters value, $Res Function(RestaurantFilters) then) =
      _$RestaurantFiltersCopyWithImpl<$Res, RestaurantFilters>;
  @useResult
  $Res call(
      {String? cuisine,
      String? search,
      double? minRating,
      double? maxDeliveryFee,
      double? minMinimumOrder,
      List<String>? tags,
      String sortBy,
      String sortOrder});
}

/// @nodoc
class _$RestaurantFiltersCopyWithImpl<$Res, $Val extends RestaurantFilters>
    implements $RestaurantFiltersCopyWith<$Res> {
  _$RestaurantFiltersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RestaurantFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cuisine = freezed,
    Object? search = freezed,
    Object? minRating = freezed,
    Object? maxDeliveryFee = freezed,
    Object? minMinimumOrder = freezed,
    Object? tags = freezed,
    Object? sortBy = null,
    Object? sortOrder = null,
  }) {
    return _then(_value.copyWith(
      cuisine: freezed == cuisine
          ? _value.cuisine
          : cuisine // ignore: cast_nullable_to_non_nullable
              as String?,
      search: freezed == search
          ? _value.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      minRating: freezed == minRating
          ? _value.minRating
          : minRating // ignore: cast_nullable_to_non_nullable
              as double?,
      maxDeliveryFee: freezed == maxDeliveryFee
          ? _value.maxDeliveryFee
          : maxDeliveryFee // ignore: cast_nullable_to_non_nullable
              as double?,
      minMinimumOrder: freezed == minMinimumOrder
          ? _value.minMinimumOrder
          : minMinimumOrder // ignore: cast_nullable_to_non_nullable
              as double?,
      tags: freezed == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RestaurantFiltersImplCopyWith<$Res>
    implements $RestaurantFiltersCopyWith<$Res> {
  factory _$$RestaurantFiltersImplCopyWith(_$RestaurantFiltersImpl value,
          $Res Function(_$RestaurantFiltersImpl) then) =
      __$$RestaurantFiltersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? cuisine,
      String? search,
      double? minRating,
      double? maxDeliveryFee,
      double? minMinimumOrder,
      List<String>? tags,
      String sortBy,
      String sortOrder});
}

/// @nodoc
class __$$RestaurantFiltersImplCopyWithImpl<$Res>
    extends _$RestaurantFiltersCopyWithImpl<$Res, _$RestaurantFiltersImpl>
    implements _$$RestaurantFiltersImplCopyWith<$Res> {
  __$$RestaurantFiltersImplCopyWithImpl(_$RestaurantFiltersImpl _value,
      $Res Function(_$RestaurantFiltersImpl) _then)
      : super(_value, _then);

  /// Create a copy of RestaurantFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cuisine = freezed,
    Object? search = freezed,
    Object? minRating = freezed,
    Object? maxDeliveryFee = freezed,
    Object? minMinimumOrder = freezed,
    Object? tags = freezed,
    Object? sortBy = null,
    Object? sortOrder = null,
  }) {
    return _then(_$RestaurantFiltersImpl(
      cuisine: freezed == cuisine
          ? _value.cuisine
          : cuisine // ignore: cast_nullable_to_non_nullable
              as String?,
      search: freezed == search
          ? _value.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      minRating: freezed == minRating
          ? _value.minRating
          : minRating // ignore: cast_nullable_to_non_nullable
              as double?,
      maxDeliveryFee: freezed == maxDeliveryFee
          ? _value.maxDeliveryFee
          : maxDeliveryFee // ignore: cast_nullable_to_non_nullable
              as double?,
      minMinimumOrder: freezed == minMinimumOrder
          ? _value.minMinimumOrder
          : minMinimumOrder // ignore: cast_nullable_to_non_nullable
              as double?,
      tags: freezed == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RestaurantFiltersImpl implements _RestaurantFilters {
  const _$RestaurantFiltersImpl(
      {this.cuisine,
      this.search,
      this.minRating,
      this.maxDeliveryFee,
      this.minMinimumOrder,
      final List<String>? tags,
      this.sortBy = 'name',
      this.sortOrder = 'asc'})
      : _tags = tags;

  factory _$RestaurantFiltersImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantFiltersImplFromJson(json);

  @override
  final String? cuisine;
  @override
  final String? search;
  @override
  final double? minRating;
  @override
  final double? maxDeliveryFee;
  @override
  final double? minMinimumOrder;
  final List<String>? _tags;
  @override
  List<String>? get tags {
    final value = _tags;
    if (value == null) return null;
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final String sortBy;
  @override
  @JsonKey()
  final String sortOrder;

  @override
  String toString() {
    return 'RestaurantFilters(cuisine: $cuisine, search: $search, minRating: $minRating, maxDeliveryFee: $maxDeliveryFee, minMinimumOrder: $minMinimumOrder, tags: $tags, sortBy: $sortBy, sortOrder: $sortOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantFiltersImpl &&
            (identical(other.cuisine, cuisine) || other.cuisine == cuisine) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.minRating, minRating) ||
                other.minRating == minRating) &&
            (identical(other.maxDeliveryFee, maxDeliveryFee) ||
                other.maxDeliveryFee == maxDeliveryFee) &&
            (identical(other.minMinimumOrder, minMinimumOrder) ||
                other.minMinimumOrder == minMinimumOrder) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.sortBy, sortBy) || other.sortBy == sortBy) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      cuisine,
      search,
      minRating,
      maxDeliveryFee,
      minMinimumOrder,
      const DeepCollectionEquality().hash(_tags),
      sortBy,
      sortOrder);

  /// Create a copy of RestaurantFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantFiltersImplCopyWith<_$RestaurantFiltersImpl> get copyWith =>
      __$$RestaurantFiltersImplCopyWithImpl<_$RestaurantFiltersImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RestaurantFiltersImplToJson(
      this,
    );
  }
}

abstract class _RestaurantFilters implements RestaurantFilters {
  const factory _RestaurantFilters(
      {final String? cuisine,
      final String? search,
      final double? minRating,
      final double? maxDeliveryFee,
      final double? minMinimumOrder,
      final List<String>? tags,
      final String sortBy,
      final String sortOrder}) = _$RestaurantFiltersImpl;

  factory _RestaurantFilters.fromJson(Map<String, dynamic> json) =
      _$RestaurantFiltersImpl.fromJson;

  @override
  String? get cuisine;
  @override
  String? get search;
  @override
  double? get minRating;
  @override
  double? get maxDeliveryFee;
  @override
  double? get minMinimumOrder;
  @override
  List<String>? get tags;
  @override
  String get sortBy;
  @override
  String get sortOrder;

  /// Create a copy of RestaurantFilters
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RestaurantFiltersImplCopyWith<_$RestaurantFiltersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
