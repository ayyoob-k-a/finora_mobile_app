import '../../../../core/utils/database_helper.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel?> login(String email, String password);
  Future<UserModel?> signup(String name, String email, String phone, String password);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<void> saveUserSession(UserModel user);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final DatabaseHelper _databaseHelper;

  AuthLocalDataSourceImpl(this._databaseHelper);

  @override
  Future<UserModel?> login(String email, String password) async {
    try {
      final db = await _databaseHelper.database;
      final result = await db.query(
        AppConstants.usersTable,
        where: 'email = ? AND password = ?',
        whereArgs: [email, password],
      );

      if (result.isNotEmpty) {
        return UserModel.fromJson(result.first);
      }
      return null;
    } catch (e) {
      throw Exception('Database error: $e');
    }
  }

  @override
  Future<UserModel?> signup(String name, String email, String phone, String password) async {
    try {
      final db = await _databaseHelper.database;
      
      // Check if user already exists
      final existingUser = await db.query(
        AppConstants.usersTable,
        where: 'email = ?',
        whereArgs: [email],
      );

      if (existingUser.isNotEmpty) {
        throw Exception('User with this email already exists');
      }

      final now = DateTime.now();
      final userData = {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'created_at': now.toIso8601String(),
        'updated_at': now.toIso8601String(),
      };

      final id = await db.insert(AppConstants.usersTable, userData);
      
      return UserModel(
        id: id,
        name: name,
        email: email,
        phone: phone,
        password: password,
        createdAt: now,
        updatedAt: now,
      );
    } catch (e) {
      throw Exception('Database error: $e');
    }
  }

  @override
  Future<void> logout() async {
    // In a real app, you might want to clear tokens or other session data
    // For now, we'll just return success
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final db = await _databaseHelper.database;
      final result = await db.query(
        AppConstants.usersTable,
        limit: 1,
        orderBy: 'updated_at DESC',
      );

      if (result.isNotEmpty) {
        return UserModel.fromJson(result.first);
      }
      return null;
    } catch (e) {
      throw Exception('Database error: $e');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final user = await getCurrentUser();
      return user != null;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> saveUserSession(UserModel user) async {
    // In a real app, you might want to save session data
    // For now, we'll just return success
  }
}
