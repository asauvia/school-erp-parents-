import 'dart:convert';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../../core/storage/secure_storage.dart';
import '../models/auth_user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheAuthUser(AuthUserModel user);
  Future<AuthUserModel?> getCachedAuthUser();
  Future<void> clearCache();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorage localStorage;
  final SecureStorage secureStorage;

  AuthLocalDataSourceImpl({
    required this.localStorage,
    required this.secureStorage,
  });

  @override
  Future<void> cacheAuthUser(AuthUserModel user) async {
    await secureStorage.write(StorageKeys.userToken, user.token);
    await localStorage.setString(StorageKeys.currentUser, json.encode(user.toJson()));
  }

  @override
  Future<AuthUserModel?> getCachedAuthUser() async {
    final userJson = localStorage.getString(StorageKeys.currentUser);
    if (userJson != null) {
      return AuthUserModel.fromJson(json.decode(userJson) as Map<String, dynamic>);
    }
    return null;
  }

  @override
  Future<void> clearCache() async {
    await secureStorage.delete(StorageKeys.userToken);
    await localStorage.remove(StorageKeys.currentUser);
  }
}
