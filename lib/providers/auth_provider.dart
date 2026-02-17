import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthState {
  final bool isAuthenticated;
  final String? userId;
  final String? userRole; // 'merchant' or 'buyer'
  final String? userName;
  final String? userEmail;
  final String? accountType; // 'rcn', 'kernel', or 'dual'
  final bool isProfileComplete;

  AuthState({
    this.isAuthenticated = false,
    this.userId,
    this.userRole,
    this.userName,
    this.userEmail,
    this.accountType,
    this.isProfileComplete = false,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    String? userId,
    String? userRole,
    String? userName,
    String? userEmail,
    String? accountType,
    bool? isProfileComplete,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      userId: userId ?? this.userId,
      userRole: userRole ?? this.userRole,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      accountType: accountType ?? this.accountType,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState());

  /// Initialize auth state from local storage
  Future<void> initializeAuth() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');
      
      if (userId != null) {
        final userRole = prefs.getString('userRole') ?? 'buyer';
        final userName = prefs.getString('userName');
        final userEmail = prefs.getString('userEmail');
        final accountType = prefs.getString('accountType');
        final isProfileComplete = prefs.getBool('isProfileComplete') ?? false;

        state = state.copyWith(
          isAuthenticated: true,
          userId: userId,
          userRole: userRole,
          userName: userName,
          userEmail: userEmail,
          accountType: accountType,
          isProfileComplete: isProfileComplete,
        );
      }
    } catch (e) {
      print('Error initializing auth: $e');
    }
  }

  /// Simulate SSO login
  Future<bool> ssoLogin(String email, String password) async {
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // Validate inputs
      if (email.isEmpty || password.isEmpty) {
        return false;
      }

      // Here you would make an actual API call to authenticate
      // For now, we'll simulate successful authentication
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      final userRole = email.contains('merchant') ? 'merchant' : 'buyer';

      // Save to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', userId);
      await prefs.setString('userRole', userRole);
      await prefs.setString('userEmail', email);
      await prefs.setString('userName', email.split('@')[0]);

      state = state.copyWith(
        isAuthenticated: true,
        userId: userId,
        userRole: userRole,
        userEmail: email,
        userName: email.split('@')[0],
        isProfileComplete: false,
      );

      return true;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  /// Complete user profile setup
  Future<bool> completeProfileSetup({
    required String firstName,
    required String lastName,
    required String accountType,
    required String industry,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('firstName', firstName);
      await prefs.setString('lastName', lastName);
      await prefs.setString('accountType', accountType);
      await prefs.setString('industry', industry);
      await prefs.setBool('isProfileComplete', true);

      state = state.copyWith(
        isProfileComplete: true,
        accountType: accountType,
        userName: '$firstName $lastName',
      );

      return true;
    } catch (e) {
      print('Profile setup error: $e');
      return false;
    }
  }

  /// Switch account/role
  Future<bool> switchAccount(String userId, String userRole) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', userId);
      await prefs.setString('userRole', userRole);

      state = state.copyWith(
        userId: userId,
        userRole: userRole,
      );

      return true;
    } catch (e) {
      print('Account switch error: $e');
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      state = AuthState();
    } catch (e) {
      print('Logout error: $e');
    }
  }
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

/// Provider to initialize authentication on app startup
final authInitializationProvider = FutureProvider<void>((ref) async {
  final authNotifier = ref.read(authStateProvider.notifier);
  await authNotifier.initializeAuth();
});
