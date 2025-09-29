import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/restaurants_repository.dart';
import '../../../meals/domain/models/meal_model.dart';

part 'restaurants_cubit.freezed.dart';
part 'restaurants_state.dart';

@injectable
class RestaurantsCubit extends Cubit<RestaurantsState> {
  final IRestaurantsRepository _restaurantsRepository;

  RestaurantsCubit(this._restaurantsRepository) : super(const RestaurantsState.initial());

  Future<void> loadRestaurants({
    RestaurantFilters? filters,
    int page = 1,
    int limit = 20,
    bool refresh = false,
  }) async {
    if (refresh || state is RestaurantsInitial) {
      emit(const RestaurantsState.loading());
    }

    final result = await _restaurantsRepository.getRestaurants(
      filters: filters,
      page: page,
      limit: limit,
    );

    result.fold(
      (failure) => emit(RestaurantsState.error(failure.message)),
      (restaurants) {
        if (page == 1 || refresh) {
          emit(RestaurantsState.loaded(restaurants, filters));
        } else {
          // Load more (pagination)
          final currentState = state;
          if (currentState is RestaurantsLoaded) {
            final allRestaurants = [...currentState.restaurants, ...restaurants];
            emit(RestaurantsState.loaded(allRestaurants, filters));
          } else {
            emit(RestaurantsState.loaded(restaurants, filters));
          }
        }
      },
    );
  }

  void applyFilters(RestaurantFilters filters) {
    loadRestaurants(filters: filters, refresh: true);
  }

  void clearFilters() {
    loadRestaurants(refresh: true);
  }

  void searchRestaurants(String searchTerm) {
    final filters = RestaurantFilters(search: searchTerm);
    loadRestaurants(filters: filters, refresh: true);
  }

  RestaurantFilters? get currentFilters {
    final currentState = state;
    if (currentState is RestaurantsLoaded) {
      return currentState.filters;
    }
    return null;
  }

  List<RestaurantModel> get currentRestaurants {
    final currentState = state;
    if (currentState is RestaurantsLoaded) {
      return currentState.restaurants;
    }
    return [];
  }
}