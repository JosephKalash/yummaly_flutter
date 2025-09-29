import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

// General failures
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

// Authentication failures
class AuthenticationFailure extends Failure {
  const AuthenticationFailure(super.message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(super.message);
}

// API failures
class BadRequestFailure extends Failure {
  const BadRequestFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure(super.message);
}

class InternalServerFailure extends Failure {
  const InternalServerFailure(super.message);
}

// Helper function to map error codes to failures
Failure mapCodeToFailure(int? statusCode, String message) {
  switch (statusCode) {
    case 400:
      return BadRequestFailure(message);
    case 401:
      return UnauthorizedFailure(message);
    case 403:
      return ForbiddenFailure(message);
    case 404:
      return NotFoundFailure(message);
    case 500:
      return InternalServerFailure(message);
    default:
      return ServerFailure(message);
  }
}