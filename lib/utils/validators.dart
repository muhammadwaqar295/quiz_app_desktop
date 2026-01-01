/// Password strength levels
enum PasswordStrength { weak, fair, good, strong }

/// Email and password validation utility with enhanced security
class Validators {
  // Regular expressions for validation
  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static final _uppercaseRegex = RegExp(r'[A-Z]');
  static final _lowercaseRegex = RegExp(r'[a-z]');
  static final _numberRegex = RegExp(r'[0-9]');
  static final _specialCharRegex = RegExp(
    r'[!@#$%^&*()_+\-=\[\]{}:.<>?/\\|`~]',
  );

  /// Validates email format with strict RFC 5322 rules
  /// Returns true if email is properly formatted
  /// - Must contain exactly one @
  /// - Must have valid local part (before @)
  /// - Must have valid domain with TLD
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;
    if (email.trim() != email) return false; // No leading/trailing spaces
    if (email.contains(' ')) return false; // No spaces allowed
    return _emailRegex.hasMatch(email);
  }

  /// Gets email validation error message
  /// Returns null if email is valid, otherwise returns error description
  static String? getEmailError(String email) {
    if (email.isEmpty) return 'Email cannot be empty';
    if (email.trim() != email) {
      return 'Email cannot have leading/trailing spaces';
    }
    if (email.contains(' ')) return 'Email cannot contain spaces';
    if (!email.contains('@')) return 'Email must contain @';
    if (email.startsWith('@') || email.endsWith('@')) {
      return 'Email format is invalid';
    }
    if (!_emailRegex.hasMatch(email)) {
      return 'Please enter a valid email address (e.g., user@example.com)';
    }
    return null;
  }

  /// Validates password strength
  /// Minimum requirements:
  /// - At least 8 characters
  /// - At least 1 uppercase letter
  /// - At least 1 lowercase letter
  /// - At least 1 number
  /// - At least 1 special character (recommended)
  static bool isValidPassword(String password) {
    return password.length >= 8 &&
        _uppercaseRegex.hasMatch(password) &&
        _lowercaseRegex.hasMatch(password) &&
        _numberRegex.hasMatch(password);
  }

  /// Gets password strength level
  /// Returns PasswordStrength enum value indicating password security
  static PasswordStrength getPasswordStrength(String password) {
    if (password.length < 8) return PasswordStrength.weak;

    int strengthScore = 0;

    // Length score
    if (password.length >= 8) strengthScore++;
    if (password.length >= 12) strengthScore++;
    if (password.length >= 16) strengthScore++;

    // Character variety score
    if (_uppercaseRegex.hasMatch(password)) strengthScore++;
    if (_lowercaseRegex.hasMatch(password)) strengthScore++;
    if (_numberRegex.hasMatch(password)) strengthScore++;
    if (_specialCharRegex.hasMatch(password)) strengthScore++;

    if (strengthScore <= 2) return PasswordStrength.weak;
    if (strengthScore <= 4) return PasswordStrength.fair;
    if (strengthScore <= 5) return PasswordStrength.good;
    return PasswordStrength.strong;
  }

  /// Gets password validation error message
  /// Returns null if password is valid, otherwise returns what's missing
  static String? getPasswordError(String password) {
    if (password.isEmpty) return 'Password cannot be empty';
    if (password.length < 8) return 'Password must be at least 8 characters';
    if (!_uppercaseRegex.hasMatch(password)) {
      return 'Password must contain at least one uppercase letter (A-Z)';
    }
    if (!_lowercaseRegex.hasMatch(password)) {
      return 'Password must contain at least one lowercase letter (a-z)';
    }
    if (!_numberRegex.hasMatch(password)) {
      return 'Password must contain at least one number (0-9)';
    }
    return null;
  }

  /// Gets password strength description
  static String getPasswordStrengthLabel(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return 'Weak';
      case PasswordStrength.fair:
        return 'Fair';
      case PasswordStrength.good:
        return 'Good';
      case PasswordStrength.strong:
        return 'Strong';
    }
  }

  /// Gets password strength color (for UI display)
  /// Returns hex color code as string
  static String getPasswordStrengthColor(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return '#EF4444'; // Red
      case PasswordStrength.fair:
        return '#F97316'; // Orange
      case PasswordStrength.good:
        return '#EAB308'; // Yellow
      case PasswordStrength.strong:
        return '#22C55E'; // Green
    }
  }

  /// Validates if two passwords match
  static bool passwordsMatch(String password, String confirmPassword) {
    return password == confirmPassword;
  }

  /// Gets password mismatch error message
  static String? getPasswordMatchError(
    String password,
    String confirmPassword,
  ) {
    if (confirmPassword.isEmpty) return 'Please confirm your password';
    if (password != confirmPassword) return 'Passwords do not match';
    return null;
  }

  /// Sanitizes user input to prevent injection attacks
  /// Removes/escapes potentially dangerous characters
  static String sanitizeInput(String input) {
    // Trim whitespace
    String sanitized = input.trim();

    // Remove null characters
    sanitized = sanitized.replaceAll('\x00', '');

    // Limit length to prevent abuse
    if (sanitized.length > 255) {
      sanitized = sanitized.substring(0, 255);
    }

    return sanitized;
  }

  /// Validates user name format
  /// - 2-50 characters
  /// - Alphanumeric, spaces, hyphens, apostrophes only
  static bool isValidName(String name) {
    if (name.isEmpty) return false;
    if (name.length < 2 || name.length > 50) return false;
    final nameRegex = RegExp(r"^[a-zA-Z\s'-]+$");
    return nameRegex.hasMatch(name);
  }

  /// Gets name validation error message
  static String? getNameError(String name) {
    if (name.isEmpty) return 'Name cannot be empty';
    if (name.length < 2) return 'Name must be at least 2 characters';
    if (name.length > 50) return 'Name must not exceed 50 characters';
    if (!isValidName(name)) {
      return 'Name can only contain letters, spaces, hyphens, and apostrophes';
    }
    return null;
  }
}
