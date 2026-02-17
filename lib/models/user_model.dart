// File: lib/models/user_model.dart

import 'package:flutter/foundation.dart';

/// User model representing application user
@immutable
class User {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String? companyName;
  final String role; // 'merchant' or 'buyer'
  final String accountType; // 'rcn', 'kernel', 'dual'
  final String? industry;
  final String? profileImageUrl;
  final bool isProfileComplete;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? phone;
  final String? address;
  final String? city;
  final String? country;
  final String? postalCode;

  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.companyName,
    required this.role,
    required this.accountType,
    this.industry,
    this.profileImageUrl,
    this.isProfileComplete = false,
    required this.createdAt,
    this.updatedAt,
    this.phone,
    this.address,
    this.city,
    this.country,
    this.postalCode,
  });

  /// Get full name
  String get fullName => '$firstName $lastName';

  /// Create user from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      companyName: json['companyName'],
      role: json['role'] ?? 'buyer',
      accountType: json['accountType'] ?? 'rcn',
      industry: json['industry'],
      profileImageUrl: json['profileImageUrl'],
      isProfileComplete: json['isProfileComplete'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      phone: json['phone'],
      address: json['address'],
      city: json['city'],
      country: json['country'],
      postalCode: json['postalCode'],
    );
  }

  /// Convert user to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
    'companyName': companyName,
    'role': role,
    'accountType': accountType,
    'industry': industry,
    'profileImageUrl': profileImageUrl,
    'isProfileComplete': isProfileComplete,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'phone': phone,
    'address': address,
    'city': city,
    'country': country,
    'postalCode': postalCode,
  };

  /// Copy with new values
  User copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? companyName,
    String? role,
    String? accountType,
    String? industry,
    String? profileImageUrl,
    bool? isProfileComplete,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? phone,
    String? address,
    String? city,
    String? country,
    String? postalCode,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      companyName: companyName ?? this.companyName,
      role: role ?? this.role,
      accountType: accountType ?? this.accountType,
      industry: industry ?? this.industry,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email;

  @override
  int get hashCode => id.hashCode ^ email.hashCode;
}
