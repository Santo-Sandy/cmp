// File: lib/utils/constants.dart

/// App-wide constants and configuration
class AppConstants {
  // App Info
  static const String appName = 'Stitch SSO Login';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Enterprise Trading Portal';

  // API Configuration
  static const String baseApiUrl = 'https://api.stitch.com/v1';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;

  // LocalStorage Keys
  static const String storageKeyUserId = 'userId';
  static const String storageKeyUserEmail = 'userEmail';
  static const String storageKeyUserName = 'userName';
  static const String storageKeyUserRole = 'userRole';
  static const String storageKeyAccountType = 'accountType';
  static const String storageKeyIsProfileComplete = 'isProfileComplete';
  static const String storageKeyFirstName = 'firstName';
  static const String storageKeyLastName = 'lastName';
  static const String storageKeyIndustry = 'industry';
  static const String storageKeyCompanyName = 'companyName';
  static const String storageKeyAuthToken = 'authToken';
  static const String storageKeyRefreshToken = 'refreshToken';

  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration loadingDuration = Duration(seconds: 2);

  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;
  static const int maxCompanyNameLength = 100;
  static const int maxDescriptionLength = 500;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Error Messages
  static const String errorInvalidEmail = 'Please enter a valid email address';
  static const String errorWeakPassword = 'Password must be at least $minPasswordLength characters';
  static const String errorRequiredField = 'This field is required';
  static const String errorNetworkError = 'Network error. Please check your connection';
  static const String errorUnauthorized = 'Unauthorized. Please login again';
  static const String errorServerError = 'Server error. Please try again later';
  static const String errorTimeout = 'Request timeout. Please try again';
  static const String errorUnknown = 'An unknown error occurred';

  // Success Messages
  static const String successLoginTitle = 'Login Successful';
  static const String successLoginMessage = 'Welcome back!';
  static const String successProfileSetup = 'Profile setup completed';
  static const String successLogout = 'Logged out successfully';
  static const String successProductAdded = 'Product added successfully';
  static const String successRequirementPosted = 'Requirement posted successfully';

  // User Roles
  static const String roleMerchant = 'merchant';
  static const String roleBuyer = 'buyer';

  // Account Types
  static const String accountTypeRcn = 'rcn';
  static const String accountTypeKernel = 'kernel';
  static const String accountTypeDual = 'dual';

  // Industries
  static const List<String> industries = [
    'Manufacturing',
    'Trading',
    'Distribution',
    'Retail',
    'Wholesale',
    'Logistics',
    'Import/Export',
    'Technology',
    'Other'
  ];

  // Account Types List
  static const List<String> accountTypes = [
    'RCN',
    'Kernel',
    'Dual Product'
  ];

  // Subscription Plans
  static const String planBasic = 'Basic';
  static const String planPro = 'Pro';
  static const String planEnterprise = 'Enterprise';

  // Routes
  static const String routeSsoLogin = '/sso-login';
  static const String routeProfileSetup = '/profile-setup';
  static const String routeMerchantDashboard = '/merchant/dashboard';
  static const String routeBuyerRcnHome = '/buyer/rcn-home';
  static const String routeAccountSwitcher = '/account-switcher';
  static const String routeSubscriptionPlans = '/subscription-plans';
}

/// Duration constants for various operations
class AppDurations {
  static const Duration veryShort = Duration(milliseconds: 200);
  static const Duration short = Duration(milliseconds: 300);
  static const Duration medium = Duration(milliseconds: 500);
  static const Duration long = Duration(seconds: 1);
  static const Duration veryLong = Duration(seconds: 2);
}

/// Padding and spacing constants
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 48.0;
}

/// Border radius constants
class AppRadius {
  static const double xs = 2.0;
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double xl = 16.0;
  static const double xxl = 20.0;
  static const double full = 9999.0;
}

/// Font size constants
class AppFontSize {
  static const double xs = 10.0;
  static const double sm = 12.0;
  static const double md = 14.0;
  static const double lg = 16.0;
  static const double xl = 18.0;
  static const double xxl = 20.0;
  static const double xxxl = 24.0;
  static const double huge = 32.0;
}

/// RegEx patterns for validation
class AppRegex {
  static final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
  );

  static final passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$'
  );

  static final phoneRegex = RegExp(r'^\d{10,15}$');

  static final urlRegex = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&/=]*)$'
  );

  static final numberRegex = RegExp(r'^\d+$');

  static final nameRegex = RegExp(r'^[a-zA-Z\s]{2,50}$');
}
