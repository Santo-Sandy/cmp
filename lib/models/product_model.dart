// File: lib/models/product_model.dart

import 'package:flutter/foundation.dart';

/// Product model for marketplace listings
@immutable
class Product {
  final String id;
  final String merchantId;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final String productType; // 'rcn' or 'kernel'
  final String? category;
  final String? imageUrl;
  final List<String>? imageUrls;
  final String status; // 'active', 'inactive', 'sold'
  final int views;
  final double rating;
  final int reviewCount;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic>? specifications;
  final String? certifications;
  final int minOrder;
  final String? shippingInfo;

  const Product({
    required this.id,
    required this.merchantId,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.productType,
    this.category,
    this.imageUrl,
    this.imageUrls,
    this.status = 'active',
    this.views = 0,
    this.rating = 0.0,
    this.reviewCount = 0,
    required this.createdAt,
    this.updatedAt,
    this.specifications,
    this.certifications,
    this.minOrder = 1,
    this.shippingInfo,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      merchantId: json['merchantId'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      quantity: json['quantity'] ?? 0,
      productType: json['productType'] ?? 'rcn',
      category: json['category'],
      imageUrl: json['imageUrl'],
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      status: json['status'] ?? 'active',
      views: json['views'] ?? 0,
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      specifications: json['specifications'],
      certifications: json['certifications'],
      minOrder: json['minOrder'] ?? 1,
      shippingInfo: json['shippingInfo'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'merchantId': merchantId,
    'name': name,
    'description': description,
    'price': price,
    'quantity': quantity,
    'productType': productType,
    'category': category,
    'imageUrl': imageUrl,
    'imageUrls': imageUrls,
    'status': status,
    'views': views,
    'rating': rating,
    'reviewCount': reviewCount,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'specifications': specifications,
    'certifications': certifications,
    'minOrder': minOrder,
    'shippingInfo': shippingInfo,
  };

  bool get isAvailable => status == 'active' && quantity > 0;
  bool get isSoldOut => quantity <= 0;
  double get discountedPrice => price * 0.9; // 10% discount example

  Product copyWith({
    String? id,
    String? merchantId,
    String? name,
    String? description,
    double? price,
    int? quantity,
    String? productType,
    String? category,
    String? imageUrl,
    List<String>? imageUrls,
    String? status,
    int? views,
    double? rating,
    int? reviewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? specifications,
    String? certifications,
    int? minOrder,
    String? shippingInfo,
  }) {
    return Product(
      id: id ?? this.id,
      merchantId: merchantId ?? this.merchantId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      productType: productType ?? this.productType,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      imageUrls: imageUrls ?? this.imageUrls,
      status: status ?? this.status,
      views: views ?? this.views,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      specifications: specifications ?? this.specifications,
      certifications: certifications ?? this.certifications,
      minOrder: minOrder ?? this.minOrder,
      shippingInfo: shippingInfo ?? this.shippingInfo,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

/// RCN Requirement model
@immutable
class RcnRequirement {
  final String id;
  final String buyerId;
  final String productName;
  final int quantity;
  final String description;
  final double? budgetRange;
  final String status; // 'open', 'in-progress', 'closed'
  final int responseCount;
  final DateTime createdAt;
  final DateTime? deadline;
  final String? deliveryLocation;
  final String? specifications;

  const RcnRequirement({
    required this.id,
    required this.buyerId,
    required this.productName,
    required this.quantity,
    required this.description,
    this.budgetRange,
    this.status = 'open',
    this.responseCount = 0,
    required this.createdAt,
    this.deadline,
    this.deliveryLocation,
    this.specifications,
  });

  factory RcnRequirement.fromJson(Map<String, dynamic> json) {
    return RcnRequirement(
      id: json['id'] ?? '',
      buyerId: json['buyerId'] ?? '',
      productName: json['productName'] ?? '',
      quantity: json['quantity'] ?? 0,
      description: json['description'] ?? '',
      budgetRange: (json['budgetRange']).toDouble(),
      status: json['status'] ?? 'open',
      responseCount: json['responseCount'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'])
          : null,
      deliveryLocation: json['deliveryLocation'],
      specifications: json['specifications'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'buyerId': buyerId,
    'productName': productName,
    'quantity': quantity,
    'description': description,
    'budgetRange': budgetRange,
    'status': status,
    'responseCount': responseCount,
    'createdAt': createdAt.toIso8601String(),
    'deadline': deadline?.toIso8601String(),
    'deliveryLocation': deliveryLocation,
    'specifications': specifications,
  };

  bool get isOpen => status == 'open';
  bool get isExpired => deadline?.isBefore(DateTime.now()) ?? false;

  RcnRequirement copyWith({
    String? id,
    String? buyerId,
    String? productName,
    int? quantity,
    String? description,
    double? budgetRange,
    String? status,
    int? responseCount,
    DateTime? createdAt,
    DateTime? deadline,
    String? deliveryLocation,
    String? specifications,
  }) {
    return RcnRequirement(
      id: id ?? this.id,
      buyerId: buyerId ?? this.buyerId,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      description: description ?? this.description,
      budgetRange: budgetRange ?? this.budgetRange,
      status: status ?? this.status,
      responseCount: responseCount ?? this.responseCount,
      createdAt: createdAt ?? this.createdAt,
      deadline: deadline ?? this.deadline,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      specifications: specifications ?? this.specifications,
    );
  }
}

/// Response to RCN requirement
@immutable
class RcnResponse {
  final String id;
  final String requirementId;
  final String merchantId;
  final double quotedPrice;
  final String description;
  final int deliveryDays;
  final String status; // 'pending', 'accepted', 'rejected'
  final DateTime createdAt;
  final DateTime? respondedAt;
  final String? notes;

  const RcnResponse({
    required this.id,
    required this.requirementId,
    required this.merchantId,
    required this.quotedPrice,
    required this.description,
    required this.deliveryDays,
    this.status = 'pending',
    required this.createdAt,
    this.respondedAt,
    this.notes,
  });

  factory RcnResponse.fromJson(Map<String, dynamic> json) {
    return RcnResponse(
      id: json['id'] ?? '',
      requirementId: json['requirementId'] ?? '',
      merchantId: json['merchantId'] ?? '',
      quotedPrice: (json['quotedPrice'] ?? 0.0).toDouble(),
      description: json['description'] ?? '',
      deliveryDays: json['deliveryDays'] ?? 0,
      status: json['status'] ?? 'pending',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      respondedAt: json['respondedAt'] != null
          ? DateTime.parse(json['respondedAt'])
          : null,
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'requirementId': requirementId,
    'merchantId': merchantId,
    'quotedPrice': quotedPrice,
    'description': description,
    'deliveryDays': deliveryDays,
    'status': status,
    'createdAt': createdAt.toIso8601String(),
    'respondedAt': respondedAt?.toIso8601String(),
    'notes': notes,
  };
}
