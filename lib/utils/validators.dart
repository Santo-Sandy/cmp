// File: lib/utils/validators.dart

import 'constants.dart';

/// Centralized validation logic
class Validators {
  /// Validate email format
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    if (!AppRegex.emailRegex.hasMatch(value)) {
      return AppConstants.errorInvalidEmail;
    }
    return null;
  }

  /// Validate password strength
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    if (value.length < AppConstants.minPasswordLength) {
      return 'Password must be at least ${AppConstants.minPasswordLength} characters';
    }
    if (!AppRegex.passwordRegex.hasMatch(value)) {
      return 'Password must contain uppercase, lowercase, number, and special character (@\$!%*?&)';
    }
    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    return null;
  }

  /// Validate name format
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    if (value.length > AppConstants.maxNameLength) {
      return 'Name cannot exceed ${AppConstants.maxNameLength} characters';
    }
    if (!AppRegex.nameRegex.hasMatch(value)) {
      return 'Name can only contain letters and spaces';
    }
    return null;
  }

  /// Validate phone number
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    final cleanedPhone = value.replaceAll(RegExp(r'[^\d]'), '');
    if (!AppRegex.phoneRegex.hasMatch(cleanedPhone)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  /// Validate URL
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    if (!AppRegex.urlRegex.hasMatch(value)) {
      return 'Please enter a valid URL';
    }
    return null;
  }

  /// Validate number
  static String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    if (!AppRegex.numberRegex.hasMatch(value)) {
      return 'Please enter a valid number';
    }
    final number = int.tryParse(value);
    if (number == null || number <= 0) {
      return 'Please enter a positive number';
    }
    return null;
  }

  /// Validate price
  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    final price = double.tryParse(value);
    if (price == null || price <= 0) {
      return 'Please enter a valid price';
    }
    return null;
  }

  /// Validate company name
  static String? validateCompanyName(String? value) {
    if (value != null && value.isNotEmpty) {
      if (value.length > AppConstants.maxCompanyNameLength) {
        return 'Company name cannot exceed ${AppConstants.maxCompanyNameLength} characters';
      }
    }
    return null;
  }

  /// Validate description
  static String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    if (value.length > AppConstants.maxDescriptionLength) {
      return 'Description cannot exceed ${AppConstants.maxDescriptionLength} characters';
    }
    if (value.length < 10) {
      return 'Description must be at least 10 characters';
    }
    return null;
  }

  /// Validate confirm password match
  static String? validatePasswordMatch(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    if (password != confirmPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  /// Validate dropdown selection
  static String? validateDropdown(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    return null;
  }

  /// Validate checkbox
  static String? validateCheckbox(bool? value) {
    if (value != true) {
      return 'You must agree to proceed';
    }
    return null;
  }

  /// Validate quantity
  static String? validateQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    final quantity = int.tryParse(value);
    if (quantity == null || quantity <= 0) {
      return 'Please enter a valid quantity';
    }
    if (quantity > 1000000) {
      return 'Quantity is too large';
    }
    return null;
  }

  /// Validate date (must be in future)
  static String? validateFutureDate(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    try {
      final date = DateTime.parse(value);
      if (date.isBefore(DateTime.now())) {
        return 'Date must be in the future';
      }
    } catch (e) {
      return 'Invalid date format';
    }
    return null;
  }

  /// Validate rating (1-5)
  static String? validateRating(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorRequiredField;
    }
    final rating = int.tryParse(value);
    if (rating == null || rating < 1 || rating > 5) {
      return 'Rating must be between 1 and 5';
    }
    return null;
  }

  /// Validate file size (in MB)
  static String? validateFileSize(int? sizeInBytes, {int maxSizeInMB = 10}) {
    if (sizeInBytes == null) {
      return 'Please select a file';
    }
    final maxSizeInBytes = maxSizeInMB * 1024 * 1024;
    if (sizeInBytes > maxSizeInBytes) {
      return 'File size must not exceed ${maxSizeInMB}MB';
    }
    return null;
  }

  /// Validate file extension
  static String? validateFileExtension(String? fileName, List<String> allowedExtensions) {
    if (fileName == null || fileName.isEmpty) {
      return 'Please select a file';
    }
    final extension = fileName.split('.').last.toLowerCase();
    if (!allowedExtensions.contains(extension)) {
      return 'Only ${allowedExtensions.join(', ')} files are allowed';
    }
    return null;
  }
}
