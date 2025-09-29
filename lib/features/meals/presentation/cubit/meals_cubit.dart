import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../domain/models/meal_model.dart';
import '../../domain/repositories/meals_repository.dart';

part 'meals_cubit.freezed.dart';
part 'meals_state.dart';

@injectable
class MealsCubit extends Cubit<MealsState> {
  final IMealsRepository _mealsRepository;

  MealsCubit(this._mealsRepository) : super(const MealsState.initial());

  Future<void> loadMeals({
    MealFilters? filters,
    int page = 1,
    int limit = 20,
    bool refresh = false,
  }) async {
    if (refresh || state is MealsInitial) {
      emit(const MealsState.loading());
    }

    final result = await _mealsRepository.getMeals(
      filters: filters,
      page: page,
      limit: limit,
    );

    result.fold(
      (failure) => emit(MealsState.error(failure.message)),
      (meals) {
        if (page == 1 || refresh) {
          emit(MealsState.loaded(meals, filters));
        } else {
          // Load more (pagination)
          final currentState = state;
          if (currentState is MealsLoaded) {
            final allMeals = [...currentState.meals, ...meals];
            emit(MealsState.loaded(allMeals, filters));
          } else {
            emit(MealsState.loaded(meals, filters));
          }
        }
      },
    );
  }

  Future<void> loadRestaurants({
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    emit(const MealsState.loadingRestaurants());

    final result = await _mealsRepository.getRestaurants(
      search: search,
      page: page,
      limit: limit,
    );

    result.fold(
      (failure) => emit(MealsState.error(failure.message)),
      (restaurants) => emit(MealsState.restaurantsLoaded(restaurants)),
    );
  }

  Future<void> loadMealDetails(String mealId) async {
    emit(const MealsState.loadingDetails());

    final result = await _mealsRepository.getMealById(mealId);

    result.fold(
      (failure) => emit(MealsState.error(failure.message)),
      (meal) => emit(MealsState.mealDetailsLoaded(meal)),
    );
  }

  Future<void> loadRestaurantMeals(String restaurantId) async {
    emit(const MealsState.loading());

    final result = await _mealsRepository.getMealsByRestaurant(restaurantId);

    result.fold(
      (failure) => emit(MealsState.error(failure.message)),
      (meals) => emit(MealsState.loaded(meals, null)),
    );
  }

  void applyFilters(MealFilters filters) {
    loadMeals(filters: filters, refresh: true);
  }

  void clearFilters() {
    loadMeals(refresh: true);
  }

  void searchMeals(String searchTerm) {
    final filters = MealFilters(searchTerm: searchTerm);
    loadMeals(filters: filters, refresh: true);
  }

  MealFilters? get currentFilters {
    final currentState = state;
    if (currentState is MealsLoaded) {
      return currentState.filters;
    }
    return null;
  }

  List<MealModel> get currentMeals {
    final currentState = state;
    if (currentState is MealsLoaded) {
      return currentState.meals;
    }
    return [];
  }
}