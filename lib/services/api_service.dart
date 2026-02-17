// File: lib/services/api_service.dart

import 'package:dio/dio.dart';
import '../models/user_model.dart';
import '../models/product_model.dart';
import '../utils/constants.dart';

/// API Response wrapper
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final int? statusCode;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.statusCode,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJson,
  ) {
    return ApiResponse(
      success: json['success'] ?? false,
      data: json['data'] != null ? fromJson(json['data']) : null,
      message: json['message'],
      statusCode: json['statusCode'],
    );
  }
}

/// Main API Service class
class ApiService {
  late final Dio _dio;
  String? _authToken;

  ApiService() {
    _initializeDio();
  }

  /// Initialize Dio with base options
  void _initializeDio() {
    final baseOptions = BaseOptions(
      baseUrl: AppConstants.baseApiUrl,
      connectTimeout: AppConstants.apiTimeout,
      receiveTimeout: AppConstants.apiTimeout,
      responseType: ResponseType.json,
      contentType: Headers.jsonContentType,
    );

    _dio = Dio(baseOptions);

    // Add interceptors
    _dio.interceptors.add(_AuthInterceptor(this));
    _dio.interceptors.add(_LoggingInterceptor());
    _dio.interceptors.add(_RetryInterceptor());
  }

  /// Set authorization token
  void setAuthToken(String token) {
    _authToken = token;
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  /// Clear authorization token
  void clearAuthToken() {
    _authToken = null;
    _dio.options.headers.remove('Authorization');
  }

  // ============= AUTHENTICATION ENDPOINTS =============

  /// Login user with email and password
  Future<ApiResponse<User>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return _handleResponse(response, User.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Register new user
  Future<ApiResponse<User>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: {
          'email': email,
          'password': password,
          'firstName': firstName,
          'lastName': lastName,
        },
      );
      return _handleResponse(response, User.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Complete profile setup
  Future<ApiResponse<User>> completeProfile({
    required String userId,
    required String firstName,
    required String lastName,
    required String accountType,
    required String industry,
    String? companyName,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/complete-profile/$userId',
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'accountType': accountType,
          'industry': industry,
          'companyName': companyName,
        },
      );
      return _handleResponse(response, User.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Refresh authentication token
  Future<ApiResponse<Map<String, dynamic>>> refreshToken(
      String refreshToken) async {
    try {
      final response = await _dio.post(
        '/auth/refresh-token',
        data: {'refreshToken': refreshToken},
      );
      return _handleResponse(response, (json) => json as Map<String, dynamic>);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Logout user
  Future<ApiResponse<void>> logout() async {
    try {
      await _dio.post('/auth/logout');
      clearAuthToken();
      return ApiResponse(success: true, message: 'Logged out successfully');
    } catch (e) {
      return _handleError(e);
    }
  }

  // ============= USER ENDPOINTS =============

  /// Get user profile
  Future<ApiResponse<User>> getUserProfile(String userId) async {
    try {
      final response = await _dio.get('/users/$userId');
      return _handleResponse(response, User.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Update user profile
  Future<ApiResponse<User>> updateProfile(
      String userId, Map<String, dynamic> data) async {
    try {
      final response = await _dio.put('/users/$userId', data: data);
      return _handleResponse(response, User.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  // ============= PRODUCT ENDPOINTS =============

  /// Get all products with pagination and filters
  Future<ApiResponse<List<Product>>> getProducts({
    int page = 1,
    int pageSize = AppConstants.defaultPageSize,
    String? productType,
    String? searchQuery,
  }) async {
    try {
      final response = await _dio.get(
        '/products',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (productType != null) 'productType': productType,
          if (searchQuery != null) 'search': searchQuery,
        },
      );
      return _handleResponse(
        response,
        (json) => (json as List).map((e) => Product.fromJson(e)).toList(),
      );
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Get product details
  Future<ApiResponse<Product>> getProduct(String productId) async {
    try {
      final response = await _dio.get('/products/$productId');
      return _handleResponse(response, Product.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Create product listing
  Future<ApiResponse<Product>> createProduct(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/products', data: data);
      return _handleResponse(response, Product.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Update product
  Future<ApiResponse<Product>> updateProduct(
    String productId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _dio.put('/products/$productId', data: data);
      return _handleResponse(response, Product.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Delete product
  Future<ApiResponse<void>> deleteProduct(String productId) async {
    try {
      await _dio.delete('/products/$productId');
      return ApiResponse(
          success: true, message: 'Product deleted successfully');
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Get merchant's products
  Future<ApiResponse<List<Product>>> getMerchantProducts(
    String merchantId, {
    int page = 1,
    int pageSize = AppConstants.defaultPageSize,
  }) async {
    try {
      final response = await _dio.get(
        '/merchants/$merchantId/products',
        queryParameters: {'page': page, 'pageSize': pageSize},
      );
      return _handleResponse(
        response,
        (json) => (json as List).map((e) => Product.fromJson(e)).toList(),
      );
    } catch (e) {
      return _handleError(e);
    }
  }

  // ============= RCN REQUIREMENT ENDPOINTS =============

  /// Get RCN requirements
  Future<ApiResponse<List<RcnRequirement>>> getRcnRequirements({
    int page = 1,
    int pageSize = AppConstants.defaultPageSize,
  }) async {
    try {
      final response = await _dio.get(
        '/rcn-requirements',
        queryParameters: {'page': page, 'pageSize': pageSize},
      );
      return _handleResponse(
        response,
        (json) =>
            (json as List).map((e) => RcnRequirement.fromJson(e)).toList(),
      );
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Get RCN requirement details
  Future<ApiResponse<RcnRequirement>> getRcnRequirement(
      String requirementId) async {
    try {
      final response = await _dio.get('/rcn-requirements/$requirementId');
      return _handleResponse(response, RcnRequirement.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Create RCN requirement
  Future<ApiResponse<RcnRequirement>> createRcnRequirement(
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _dio.post('/rcn-requirements', data: data);
      return _handleResponse(response, RcnRequirement.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Post response to RCN requirement
  Future<ApiResponse<RcnResponse>> postRcnResponse(
    String requirementId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _dio.post(
        '/rcn-requirements/$requirementId/responses',
        data: data,
      );
      return _handleResponse(response, RcnResponse.fromJson);
    } catch (e) {
      return _handleError(e);
    }
  }

  /// Get RCN responses for requirement
  Future<ApiResponse<List<RcnResponse>>> getRcnResponses(
    String requirementId, {
    int page = 1,
    int pageSize = AppConstants.defaultPageSize,
  }) async {
    try {
      final response = await _dio.get(
        '/rcn-requirements/$requirementId/responses',
        queryParameters: {'page': page, 'pageSize': pageSize},
      );
      return _handleResponse(
        response,
        (json) => (json as List).map((e) => RcnResponse.fromJson(e)).toList(),
      );
    } catch (e) {
      return _handleError(e);
    }
  }

  // ============= UTILITY METHODS =============

  /// Handle successful API response
  ApiResponse<T> _handleResponse<T>(
    Response response,
    T Function(dynamic) fromJson,
  ) {
    try {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        final success = data['success'] ?? true;
        final message = data['message'];
        final payload = data['data'];

        if (payload != null) {
          return ApiResponse(
            success: success,
            data: fromJson(payload),
            message: message,
            statusCode: response.statusCode,
          );
        } else {
          return ApiResponse(
            success: success,
            message: message,
            statusCode: response.statusCode,
          );
        }
      }
      return ApiResponse(success: true, data: fromJson(data));
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Error parsing response: ${e.toString()}',
        statusCode: response.statusCode,
      );
    }
  }

  /// Handle API errors
  ApiResponse<T> _handleError<T>(dynamic error) {
    String message = AppConstants.errorUnknown;
    int? statusCode;

    if (error is DioException) {
      statusCode = error.response?.statusCode;
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          message = AppConstants.errorTimeout;
          break;
        case DioExceptionType.badResponse:
          if (statusCode == 401) {
            message = AppConstants.errorUnauthorized;
          } else if (statusCode == 500) {
            message = AppConstants.errorServerError;
          } else {
            message = error.response?.data['message'] ??
                AppConstants.errorServerError;
          }
          break;
        case DioExceptionType.connectionError:
          message = AppConstants.errorNetworkError;
          break;
        default:
          message = error.message ?? AppConstants.errorUnknown;
      }
    }

    return ApiResponse<T>(
      success: false,
      message: message,
      statusCode: statusCode,
    );
  }
}

/// Auth Interceptor for token refresh
class _AuthInterceptor extends Interceptor {
  final ApiService apiService;

  _AuthInterceptor(this.apiService);

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token expired, refresh it
      // In a real app, implement refresh token logic here
    }
    return handler.next(err);
  }
}

/// Logging Interceptor for debugging
class _LoggingInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    print('🚀 REQUEST: ${options.method} ${options.path}');
    print('📦 DATA: ${options.data}');
    return handler.next(options);
  }

  @override
  Future<void> onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    print('✅ RESPONSE: ${response.statusCode} ${response.requestOptions.path}');
    return handler.next(response);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    print('❌ ERROR: ${err.message}');
    return handler.next(err);
  }
}

/// Retry Interceptor for failed requests
class _RetryInterceptor extends Interceptor {
  int retryCount = 0;

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    if (retryCount < AppConstants.maxRetries && _isRetryable(err)) {
      retryCount++;
      print('🔄 RETRY $retryCount/${AppConstants.maxRetries}');
      await Future.delayed(Duration(seconds: retryCount));
      return handler.resolve(await handler.dio.request(
        err.requestOptions.path,
        options: Options(
          method: err.requestOptions.method,
          headers: err.requestOptions.headers,
        ),
        data: err.requestOptions.data,
        queryParameters: err.requestOptions.queryParameters,
      ));
    }
    retryCount = 0;
    return handler.next(err);
  }

  bool _isRetryable(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        (err.response?.statusCode == 503);
  }
}
