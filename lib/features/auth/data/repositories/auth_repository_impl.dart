import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/errors/failures.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(this._localDataSource);

  @override
  Future<User?> login(String email, String password) async {
    try {
      final user = await _localDataSource.login(email, password);
      if (user != null) {
        await _localDataSource.saveUserSession(user);
        return user;
      }
      return null;
    } catch (e) {
      throw const AuthFailure('Login failed');
    }
  }

  @override
  Future<User?> signup(String name, String email, String phone, String password) async {
    try {
      final user = await _localDataSource.signup(name, email, phone, password);
      if (user != null) {
        await _localDataSource.saveUserSession(user);
        return user;
      }
      return null;
    } catch (e) {
      throw const AuthFailure('Signup failed');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _localDataSource.logout();
    } catch (e) {
      throw const AuthFailure('Logout failed');
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      return await _localDataSource.getCurrentUser();
    } catch (e) {
      throw const AuthFailure('Failed to get current user');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      return await _localDataSource.isLoggedIn();
    } catch (e) {
      return false;
    }
  }
}
