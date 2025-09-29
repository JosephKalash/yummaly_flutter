import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../domain/models/user_model.dart';

abstract class IAuthLocalDataSource {
  Future<void> saveUserData(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearUserData();
  Future<bool> isTokenValid();
  bool hasValidToken();
}

@Injectable(as: IAuthLocalDataSource)
class AuthLocalDataSource implements IAuthLocalDataSource {
  static const String userKey = 'cached_user';
  static const String tokenKey = 'yummaly_token';

  final SharedPreferences _prefs;

  AuthLocalDataSource(this._prefs);

  @override
  Future<void> saveUserData(UserModel user) async {
    await _prefs.setString(userKey, jsonEncode(user.toJson()));
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final userJson = _prefs.getString(userKey);
    if (userJson == null) return null;

    try {
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(userMap);
    } catch (e) {
      // Clear invalid cached data
      await clearUserData();
      return null;
    }
  }

  @override
  Future<void> clearUserData() async {
    await _prefs.remove(userKey);
    await _prefs.remove(tokenKey);
  }

  @override
  Future<bool> isTokenValid() async {
    final token = _prefs.getString(tokenKey);
    if (token == null) return false;

    try {
      return !JwtDecoder.isExpired(token);
    } catch (e) {
      return false;
    }
  }

  @override
  bool hasValidToken() {
    final token = _prefs.getString(tokenKey);
    if (token == null) return false;

    try {
      return !JwtDecoder.isExpired(token);
    } catch (e) {
      return false;
    }
  }
}