import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../logical/errors/failures.dart';
import '../services/network_service.dart';

/// Generic helper function for repository pattern
/// Handles network checking, error handling, and caching
/// Following DRY principle - single source of truth for API call logic
Future<Either<Failure, T>> sendRequest<T>(
  Future<T> Function() call, {
  required NetworkService networkService,
  Function(T)? cacheCall,
}) async {
  // Check network connectivity
  if (!await networkService.isConnected) {
    return const Left(NetworkFailure('No internet connection'));
  }

  try {
    // Execute the remote call
    final T result = await call();

    // Cache the result if caching function is provided
    await cacheCall?.call(result);

    return Right(result);
  } on Failure catch (e) {
    // Already a mapped failure, return it
    return Left(e);
  } on DioException catch (e) {
    // Handle Dio exceptions
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        (e.response?.statusCode ?? 0) >= 500) {
      return const Left(ServerFailure('Server error occurred'));
    }

    if (e.response?.statusCode == 401) {
      return const Left(UnauthorizedFailure('Unauthorized access'));
    }

    if (e.response?.statusCode == 404) {
      return const Left(NotFoundFailure('Resource not found'));
    }

    // Return a generic HTTP failure with message
    final errorMessage = e.response?.data?['error'] ?? e.message ?? 'Request failed';
    return Left(ServerFailure(errorMessage));
  } catch (e) {
    // Catch any other unexpected errors
    return Left(ServerFailure(e.toString()));
  }
}
