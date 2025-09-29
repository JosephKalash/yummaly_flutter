import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../domain/models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_cubit.freezed.dart';
part 'auth_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final IAuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(const AuthState.initial());

  Future<void> login(String email, String password) async {
    emit(const AuthState.loading());

    final request = LoginRequest(email: email, password: password);
    final result = await _authRepository.login(request);

    result.fold(
      (failure) => emit(AuthState.error(failure.message)),
      (authResponse) => emit(AuthState.authenticated(authResponse.user)),
    );
  }

  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phoneNumber,
  }) async {
    emit(const AuthState.loading());

    final request = RegisterRequest(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
    );

    final result = await _authRepository.register(request);

    result.fold(
      (failure) => emit(AuthState.error(failure.message)),
      (authResponse) => emit(AuthState.authenticated(authResponse.user)),
    );
  }

  Future<void> logout() async {
    emit(const AuthState.loading());

    final result = await _authRepository.logout();

    result.fold(
      (failure) => emit(AuthState.error(failure.message)),
      (_) => emit(const AuthState.unauthenticated()),
    );
  }

  Future<void> getCurrentUser() async {
    emit(const AuthState.loading());

    final result = await _authRepository.getCurrentUser();

    result.fold(
      (failure) => emit(const AuthState.unauthenticated()),
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> updateProfile(UserModel user) async {
    emit(const AuthState.loading());

    final result = await _authRepository.updateProfile(user);

    result.fold(
      (failure) => emit(AuthState.error(failure.message)),
      (updatedUser) => emit(AuthState.authenticated(updatedUser)),
    );
  }

  void checkAuthStatus() {
    if (_authRepository.isLoggedIn()) {
      getCurrentUser();
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  bool get isLoggedIn => _authRepository.isLoggedIn();

  UserModel? get currentUser {
    return state.maybeWhen(
      authenticated: (user) => user,
      orElse: () => null,
    );
  }

  bool get isAdmin {
    final user = currentUser;
    return user?.email == 'demo@yummaly.com';
  }
}