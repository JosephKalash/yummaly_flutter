import 'package:dartz/dartz.dart';
import '../errors/failures.dart';

// Type definitions for clean architecture
typedef FutureEither<T> = Future<Either<Failure, T>>;
typedef FutureVoid = Future<Either<Failure, void>>;

// Base model class
abstract class BaseModel {
  Map<String, dynamic> toJson();
}

// Base response wrapper
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final String? error;

  const ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.error,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'],
      message: json['message'],
      error: json['error'],
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'data': data,
        'message': message,
        'error': error,
      };
}

// Pagination wrapper
class PaginatedResponse<T> {
  final List<T> items;
  final int page;
  final int limit;
  final int total;
  final int totalPages;

  const PaginatedResponse({
    required this.items,
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonT,
  ) {
    return PaginatedResponse<T>(
      items: (json['data'] as List?)?.map(fromJsonT).toList() ?? [],
      page: json['pagination']?['page'] ?? 1,
      limit: json['pagination']?['limit'] ?? 20,
      total: json['pagination']?['total'] ?? 0,
      totalPages: json['pagination']?['totalPages'] ?? 0,
    );
  }
}