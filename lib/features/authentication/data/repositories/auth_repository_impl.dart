import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/data/repository_helper.dart';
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
    return sendRequest<AuthResponse>(
      () => _remoteDataSource.login(request),
      networkService: _networkService,
      cacheCall: (authResponse) => _localDataSource.saveUserData(authResponse.user),
    );
  }

  @override
  FutureEither<AuthResponse> register(RegisterRequest request) async {
    return sendRequest<AuthResponse>(
      () => _remoteDataSource.register(request),
      networkService: _networkService,
      cacheCall: (authResponse) => _localDataSource.saveUserData(authResponse.user),
    );
  }

  @override
  FutureEither<void> logout() async {
    return sendRequest<void>(
      () async {
        await _remoteDataSource.logout();
        return;
      },
      networkService: _networkService,
      cacheCall: (_) => _localDataSource.clearUserData(),
    ).then((result) {
      // Always clear local data even if remote logout fails
      _localDataSource.clearUserData();
      return const Right(null);
    });
  }

  @override
  FutureEither<UserModel> getCurrentUser() async {
    // First check if we have a valid token
    if (!await _localDataSource.isTokenValid()) {
      return const Left(UnauthorizedFailure('Token expired'));
    }

    // Try to get from cache first
    final cachedUser = await _localDataSource.getCachedUser();
    if (cachedUser != null) {
      // If we have network, try to sync with server
      if (await _networkService.isConnected) {
        final result = await sendRequest<UserModel>(
          () => _remoteDataSource.getCurrentUser(),
          networkService: _networkService,
          cacheCall: _localDataSource.saveUserData,
        );
        // Return cached data if remote fails
        return result.fold((_) => Right(cachedUser), (user) => Right(user));
      }
      return Right(cachedUser);
    }

    // No cached data, must fetch from server
    return sendRequest<UserModel>(
      () => _remoteDataSource.getCurrentUser(),
      networkService: _networkService,
      cacheCall: _localDataSource.saveUserData,
    );
  }

  @override
  FutureEither<UserModel> updateProfile(UserModel user) async {
    return sendRequest<UserModel>(
      () => _remoteDataSource.updateProfile(user),
      networkService: _networkService,
      cacheCall: _localDataSource.saveUserData,
    );
  }

  @override
  FutureEither<bool> refreshToken() async {
    return sendRequest<bool>(
      () => _remoteDataSource.refreshToken(),
      networkService: _networkService,
    );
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