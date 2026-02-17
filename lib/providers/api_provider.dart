// File: lib/providers/api_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../models/product_model.dart';

/// API Service provider
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

/// Products provider - fetch all products
final productsProvider = FutureProvider.family<List<Product>, int>((ref, page) async {
  final apiService = ref.watch(apiServiceProvider);
  final response = await apiService.getProducts(page: page);
  if (response.success && response.data != null) {
    return response.data!;
  } else {
    throw Exception(response.message ?? 'Failed to fetch products');
  }
});

/// Search products provider
final searchProductsProvider = FutureProvider.family<List<Product>, String>((
  ref,
  searchQuery,
) async {
  final apiService = ref.watch(apiServiceProvider);
  final response = await apiService.getProducts(searchQuery: searchQuery);
  if (response.success && response.data != null) {
    return response.data!;
  } else {
    throw Exception(response.message ?? 'Failed to search products');
  }
});

/// RCN requirements provider
final rcnRequirementsProvider = FutureProvider.family<List<RcnRequirement>, int>(
  (ref, page) async {
    final apiService = ref.watch(apiServiceProvider);
    final response = await apiService.getRcnRequirements(page: page);
    if (response.success && response.data != null) {
      return response.data!;
    } else {
      throw Exception(response.message ?? 'Failed to fetch requirements');
    }
  },
);

/// Single product provider
final productDetailProvider = FutureProvider.family<Product, String>((ref, productId) async {
  final apiService = ref.watch(apiServiceProvider);
  final response = await apiService.getProduct(productId);
  if (response.success && response.data != null) {
    return response.data!;
  } else {
    throw Exception(response.message ?? 'Failed to fetch product');
  }
});

/// File: lib/providers/product_provider.dart

/// Product state notifier for local state management
class ProductNotifier extends StateNotifier<List<Product>> {
  final ApiService apiService;

  ProductNotifier(this.apiService) : super([]);

  Future<void> loadProducts({int page = 1}) async {
    final response = await apiService.getProducts(page: page);
    if (response.success && response.data != null) {
      state = response.data!;
    }
  }

  void addProduct(Product product) {
    state = [...state, product];
  }

  void removeProduct(String productId) {
    state = state.where((p) => p.id != productId).toList();
  }

  void updateProduct(Product product) {
    state = state.map((p) => p.id == product.id ? product : p).toList();
  }
}

final productNotifierProvider =
    StateNotifierProvider<ProductNotifier, List<Product>>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return ProductNotifier(apiService);
});
