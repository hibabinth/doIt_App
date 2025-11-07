// db_function.dart
import 'package:doit_app/db/db_models.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Add this class at the top of your db_function.dart file
// (before the DBFunction class)

class FormValidation {
  // Email validation for signup
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  // Name validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  // Password validation for signup
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // Login email validation
  static String? validateLoginEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  // Login password validation
  static String? validateLoginPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    return null;
  }

  // Validate all signup fields at once
  static Map<String, String?> validateSignUpFields({
    required String name,
    required String email,
    required String password,
  }) {
    return {
      'name': validateName(name),
      'email': validateEmail(email),
      'password': validatePassword(password),
    };
  }

  // Validate all login fields at once
  static Map<String, String?> validateLoginFields({
    required String email,
    required String password,
  }) {
    return {
      'email': validateLoginEmail(email),
      'password': validateLoginPassword(password),
    };
  }

  // Check if all fields are valid
  static bool areAllFieldsValid(Map<String, String?> validationResult) {
    return validationResult.values.every((error) => error == null);
  }
}

class DBFunction {
  static final Box<UserModel> userBox = Hive.box<UserModel>('userBox');

  // Sign up
  static Future<String> registerUser(UserModel user) async {
    final existingUser = userBox.values.where((u) => u.email == user.email);

    if (existingUser.isNotEmpty) {
      return "User already exists";
    } else {
      final userId = '${DateTime.now().millisecondsSinceEpoch}';

      final newUser = UserModel(
        userId: userId,
        name: user.name,
        email: user.email,
        password: user.password,
      );

      await userBox.put(userId, newUser);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('currentUserId', userId);
      print("Registered userId: $userId"); // 🔹 debug

      return "Success";
    }
  }

  // Login
  static Future<String> loginUser(String email, String password) async {
    try {
      final user = userBox.values.firstWhere((u) => u.email == email);

      if (user.password == password) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('currentUserId', user.userId);

        print("Logged in userId: ${user.userId}"); // 🔹 debug

        return "Success";
      } else {
        return "Invalid password";
      }
    } catch (e) {
      return "User not found";
    }
  }

  // Logout function
  static Future<void> logoutUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUserId');
    await prefs.remove('isLoggedIn');
  }

  static Future<String?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('currentUserId');
  }

  static Future<UserModel?> getCurrentUser() async {
    final userId = await getCurrentUserId();
    if (userId != null && userBox.containsKey(userId)) {
      return userBox.get(userId);
    }
    return null;
  }
}
