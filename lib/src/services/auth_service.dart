import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class AuthService {
  /// Sign up a new user
  static Future<ParseUser?> signUp({
    required String email,
    required String password,
  }) async {
    final user = ParseUser(email, password, email);

    final response = await user.signUp();

    if (response.success) {
      return user;
    } else {
      throw response.error?.message ?? "Signup failed";
    }
  }

  /// Login user
  static Future<ParseUser?> login({
    required String email,
    required String password,
  }) async {
    final user = ParseUser(email, password, null);

    final response = await user.login();

    if (response.success) {
      return user;
    } else {
      throw response.error?.message ?? "Login failed";
    }
  }

  /// Logout user
  static Future<void> logout() async {
    final currentUser = await ParseUser.currentUser();
    if (currentUser != null) {
      await currentUser.logout();
    }
  }

  /// Get currently logged-in user
  static Future<ParseUser?> getCurrentUser() async {
    return await ParseUser.currentUser() as ParseUser?;
  }
}
