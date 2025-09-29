part of 'restaurants_cubit.dart';

@freezed
class RestaurantsState with _$RestaurantsState {
  const factory RestaurantsState.initial() = RestaurantsInitial;
  const factory RestaurantsState.loading() = RestaurantsLoading;
  const factory RestaurantsState.loaded(
    List<RestaurantModel> restaurants,
    RestaurantFilters? filters,
  ) = RestaurantsLoaded;
  const factory RestaurantsState.error(String message) = RestaurantsError;
}