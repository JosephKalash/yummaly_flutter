import '../../../../core/logical/abstract/models.dart';
import '../models/user_model.dart';

abstract class IAuthRepository {
  FutureEither<AuthResponse> login(LoginRequest request);
  FutureEither<AuthResponse> register(RegisterRequest request);
  FutureEither<void> logout();
  FutureEither<UserModel> getCurrentUser();
  FutureEither<UserModel> updateProfile(UserModel user);
  FutureEither<bool> refreshToken();
  bool isLoggedIn();
  bool tryAutoLogin();
}