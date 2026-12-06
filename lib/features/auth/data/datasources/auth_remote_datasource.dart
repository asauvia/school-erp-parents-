import '../../../../core/error/app_exception.dart';
import '../../../../data/dummy/dummy_users.dart';
import '../../../../data/common/data_constants.dart';
import '../models/auth_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthUserModel> login(String email, String password);
}

class DummyAuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<AuthUserModel> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));

    if (email == 'parent@example.com' && password == 'password123') {
      return AuthUserModel.fromJson(dummyParentUser);
    } else {
      throw AuthenticationException('Invalid email or password');
    }
  }
}
