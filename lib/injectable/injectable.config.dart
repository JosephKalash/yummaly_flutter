// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../core/services/network_service.dart' as _i759;
import '../features/authentication/data/datasources/auth_local_datasource.dart'
    as _i888;
import '../features/authentication/data/datasources/auth_remote_datasource.dart'
    as _i87;
import '../features/authentication/data/repositories/auth_repository_impl.dart'
    as _i781;
import '../features/authentication/domain/repositories/auth_repository.dart'
    as _i716;
import '../features/authentication/presentation/cubit/auth_cubit.dart' as _i395;
import '../features/meals/data/datasources/meals_remote_datasource.dart'
    as _i745;
import '../features/meals/data/repositories/meals_repository_impl.dart'
    as _i1066;
import '../features/meals/domain/repositories/meals_repository.dart' as _i251;
import '../features/meals/presentation/cubit/meals_cubit.dart' as _i252;
import '../features/restaurants/data/datasources/restaurants_remote_datasource.dart'
    as _i82;
import '../features/restaurants/data/repositories/restaurants_repository_impl.dart'
    as _i233;
import '../features/restaurants/domain/repositories/restaurants_repository.dart'
    as _i703;
import '../features/restaurants/presentation/cubit/restaurants_cubit.dart'
    as _i905;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i759.NetworkService>(
        () => _i759.NetworkService(gh<_i460.SharedPreferences>()));
    gh.factory<_i888.IAuthLocalDataSource>(
        () => _i888.AuthLocalDataSource(gh<_i460.SharedPreferences>()));
    gh.factory<_i87.IAuthRemoteDataSource>(
        () => _i87.AuthRemoteDataSource(gh<_i759.NetworkService>()));
    gh.factory<_i82.IRestaurantsRemoteDataSource>(
        () => _i82.RestaurantsRemoteDataSource(gh<_i759.NetworkService>()));
    gh.factory<_i745.IMealsRemoteDataSource>(
        () => _i745.MealsRemoteDataSource(gh<_i759.NetworkService>()));
    gh.factory<_i251.IMealsRepository>(() => _i1066.MealsRepositoryImpl(
          gh<_i745.IMealsRemoteDataSource>(),
          gh<_i759.NetworkService>(),
        ));
    gh.factory<_i716.IAuthRepository>(() => _i781.AuthRepositoryImpl(
          gh<_i87.IAuthRemoteDataSource>(),
          gh<_i888.IAuthLocalDataSource>(),
          gh<_i759.NetworkService>(),
        ));
    gh.factory<_i703.IRestaurantsRepository>(
        () => _i233.RestaurantsRepositoryImpl(
              gh<_i82.IRestaurantsRemoteDataSource>(),
              gh<_i759.NetworkService>(),
            ));
    gh.factory<_i395.AuthCubit>(
        () => _i395.AuthCubit(gh<_i716.IAuthRepository>()));
    gh.factory<_i905.RestaurantsCubit>(
        () => _i905.RestaurantsCubit(gh<_i703.IRestaurantsRepository>()));
    gh.factory<_i252.MealsCubit>(
        () => _i252.MealsCubit(gh<_i251.IMealsRepository>()));
    return this;
  }
}
