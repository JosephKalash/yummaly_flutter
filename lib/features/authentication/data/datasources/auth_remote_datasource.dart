import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/logical/abstract/models.dart';
import '../../../../core/logical/errors/failures.dart';
import '../../../../core/services/network_service.dart';
import '../../domain/models/user_model.dart';

abstract class IAuthRemoteDataSource {
  Future<AuthResponse> login(LoginRequest request);
  Future<AuthResponse> register(RegisterRequest request);
  Future<void> logout();
  Future<UserModel> getCurrentUser();
  Future<UserModel> updateProfile(UserModel user);
  Future<bool> refreshToken();
}

@Injectable(as: IAuthRemoteDataSource)
class AuthRemoteDataSource implements IAuthRemoteDataSource {
  final NetworkService _networkService;

  AuthRemoteDataSource(this._networkService);

  @override
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _networkService.dio.post(
        '/auth/login',
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Login failed');
      }

      final authResponse = AuthResponse.fromJson(apiResponse.data!);

      // Store token
      await _networkService.setToken(authResponse.token);

      return authResponse;
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Login failed',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }

  @override
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _networkService.dio.post(
        '/auth/register',
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Registration failed');
      }

      final authResponse = AuthResponse.fromJson(apiResponse.data!);

      // Store token
      await _networkService.setToken(authResponse.token);

      return authResponse;
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Registration failed',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _networkService.dio.post('/auth/logout');
    } catch (e) {
      // Continue with local logout even if server logout fails
    } finally {
      await _networkService.clearToken();
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _networkService.dio.get('/users/profile');

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to get user profile');
      }

      return UserModel.fromJson(apiResponse.data!);
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Failed to get user profile',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }

  @override
  Future<UserModel> updateProfile(UserModel user) async {
    try {
      final response = await _networkService.dio.put(
        '/users/profile',
        data: user.toJson(),
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ServerFailure(apiResponse.error ?? 'Failed to update profile');
      }

      return UserModel.fromJson(apiResponse.data!);
    } on DioException catch (e) {
      if (e.response != null) {
        final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
          e.response!.data,
          null,
        );
        throw mapCodeToFailure(
          e.response!.statusCode,
          apiResponse.error ?? 'Failed to update profile',
        );
      }
      throw NetworkFailure(e.message ?? 'Network error occurred');
    }
  }

  @override
  Future<bool> refreshToken() async {
    try {
      final response = await _networkService.dio.post('/auth/refresh');

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        return false;
      }

      final token = apiResponse.data!['token'] as String?;
      if (token != null) {
        await _networkService.setToken(token);
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }
}