part of 'meals_cubit.dart';

@freezed
class MealsState with _$MealsState {
  const factory MealsState.initial() = MealsInitial;
  const factory MealsState.loading() = MealsLoading;
  const factory MealsState.loadingRestaurants() = MealsLoadingRestaurants;
  const factory MealsState.loadingDetails() = MealsLoadingDetails;
  const factory MealsState.loaded(
    List<MealModel> meals,
    MealFilters? filters,
  ) = MealsLoaded;
  const factory MealsState.restaurantsLoaded(
    List<RestaurantModel> restaurants,
  ) = MealsRestaurantsLoaded;
  const factory MealsState.mealDetailsLoaded(MealModel meal) = MealDetailsLoaded;
  const factory MealsState.error(String message) = MealsError;
}