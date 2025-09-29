import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../../core/logical/errors/failures.dart';
import '../../../../core/services/network_service.dart';
import '../../domain/models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

@Injectable(as: IAuthRepository)
class AuthRepositoryImpl implements IAuthRepository {
  final IAuthRemoteDataSource _remoteDataSource;
  final IAuthLocalDataSource _localDataSource;
  final NetworkService _networkService;

  AuthRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkService,
  );

  @override
  FutureEither<AuthResponse> login(LoginRequest request) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final authResponse = await _remoteDataSource.login(request);
      await _localDataSource.saveUserData(authResponse.user);
      return Right(authResponse);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<AuthResponse> register(RegisterRequest request) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final authResponse = await _remoteDataSource.register(request);
      await _localDataSource.saveUserData(authResponse.user);
      return Right(authResponse);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<void> logout() async {
    try {
      await _remoteDataSource.logout();
      await _localDataSource.clearUserData();
      return const Right(null);
    } catch (e) {
      // Clear local data even if remote logout fails
      await _localDataSource.clearUserData();
      return const Right(null);
    }
  }

  @override
  FutureEither<UserModel> getCurrentUser() async {
    try {
      // First check if we have a valid token
      if (!await _localDataSource.isTokenValid()) {
        return const Left(UnauthorizedFailure('Token expired'));
      }

      // Try to get from cache first
      final cachedUser = await _localDataSource.getCachedUser();
      if (cachedUser != null) {
        // If we have network, try to sync with server
        if (await _networkService.isConnected) {
          try {
            final remoteUser = await _remoteDataSource.getCurrentUser();
            await _localDataSource.saveUserData(remoteUser);
            return Right(remoteUser);
          } catch (e) {
            // Return cached data if remote fails
            return Right(cachedUser);
          }
        }
        return Right(cachedUser);
      }

      // No cached data, must fetch from server
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final user = await _remoteDataSource.getCurrentUser();
      await _localDataSource.saveUserData(user);
      return Right(user);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<UserModel> updateProfile(UserModel user) async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final updatedUser = await _remoteDataSource.updateProfile(user);
      await _localDataSource.saveUserData(updatedUser);
      return Right(updatedUser);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  FutureEither<bool> refreshToken() async {
    try {
      if (!await _networkService.isConnected) {
        return const Left(NetworkFailure('No internet connection'));
      }

      final success = await _remoteDataSource.refreshToken();
      return Right(success);
    } catch (e) {
      return const Right(false);
    }
  }

  @override
  bool isLoggedIn() {
    return _localDataSource.hasValidToken();
  }

  @override
  bool tryAutoLogin() {
    return _localDataSource.hasValidToken();
  }
}