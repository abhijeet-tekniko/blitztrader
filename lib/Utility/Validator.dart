
class Validator {
  static String? isEmailValid({required String? value}) {
    if (value == null || value
        .trim()
        .isEmpty) {
      return "Please enter email";
    } else if (!RegExp(
        r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(value)) {
      return "Please enter valid email";
    } else {
      return null;
    }
  }

  static String? isNameValid({required String? value}) {
    if (value == null || value.trim().toString().isEmpty) {
      return "Please enter name";
    } else if (!RegExp(r'^[a-z A-Z,.\-]+$').hasMatch(value)) {
      return "Please enter valid name";
    } else if (value.trim().length > 20) {
      return "Name length less than twenty";
    } else {
      return null;
    }
  }

  static String? isNumberValid({required String? value}) {
    if (value == null || value.trim().toString().isEmpty) {
      return "Please enter mobile number";
    } else if (value.trim().length < 10 || value.trim().length > 12) {
      return "Please enter valid number";
    } else {
      return null;
    }
  }

  // static String? isPasswordValid({required String? value}) {
  //   if (value == null || value.trim().toString().isEmpty) {
  //     return "Please enter password";
  //   } else if (value.trim().length < 6) {
  //     return "Password Must be more than 5 characters";
  //   } else if (!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(value)) {
  //     return ("Password should contain upper,lower,digit and special character");
  //   } else {
  //     return null;
  //   }
  // }

  static String? isEmpty({required String? value}) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a password.";
    }}

  static String? isPasswordValid({required String? value}) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a password.";
    }
    if (value.trim().length < 6) {
      return "Password must be at least 6 characters long.";
    }
    if (!RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
      // return "Password must contain at least one uppercase letter.";
      return "Include at least one uppercase letter.";
    }
    if (!RegExp(r'^(?=.*[a-z])').hasMatch(value)) {
      // return "Password must contain at least one lowercase letter.";
      return "Include at least one lowercase letter.";
    }
    if (!RegExp(r'^(?=.*[0-9])').hasMatch(value)) {
      return "Password must contain at least one digit.";
    }
    if (!RegExp(r'^(?=.*[!@#\$&*~])').hasMatch(value)) {
      // return "Password must contain at least one special character (!@#\$&*~).";
      return "Include one special character (!@#\$&*~).";
    }
    return null; // Password is valid
  }

  static String? isNewPasswordValid({required String? value}) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a new password.";
    }
    if (value.trim().length < 6) {
      return "Password must be at least 6 characters long.";
    }
    if (!RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
      return "Password must contain at least one uppercase letter.";
    }
    if (!RegExp(r'^(?=.*[a-z])').hasMatch(value)) {
      return "Password must contain at least one lowercase letter.";
    }
    if (!RegExp(r'^(?=.*[0-9])').hasMatch(value)) {
      return "Password must contain at least one digit.";
    }
    if (!RegExp(r'^(?=.*[!@#\$&*~])').hasMatch(value)) {
      return "Password must contain at least one special character (!@#\$&*~).";
    }
    return null; // Password is valid
  }

  static String? isConfirmPasswordValid({required String? password, required String? confirmPassword}) {
    if (confirmPassword == null || confirmPassword.trim().isEmpty) {
      return "Please enter a confirm password.";
    }
    if (confirmPassword != password) {
      return "Passwords do not match.";
    }
    return null; // Confirm password is valid.
  }

  static String? isValid({required String? value, required String title}) {
    if (value == null || value.trim().toString().isEmpty) {
      return "Please enter $title";
    } else if (value.trim().length < 3) {
      return "$title Must be more than 3 characters";
    } else {
      return null;
    }
  }

  static String? isValidReferralCode({required String? value}) {
    if (value == null || value.trim().toString().isEmpty) {
      return "Please enter referral code";
    }
    else {
      return null;
    }
  }

  static String? isValid1({required String? value, required String title}) {
    if (value == null || value.trim().toString().isEmpty) {
      return title;
    } else if (value.trim().length < 3) {
      return "$title Must be more than 3 characters";
    } else {
      return null;
    }
  }

  static String? isAccountNumberValid({required String? value}) {
    if (value == null || value.trim().toString().isEmpty) {
      return "Please enter Account Number";
    } else if (value.trim().length < 10) {
      return "Account Number Must be more than 10 characters";
    } else {
      return null;
    }
  }

  static String? isBankNameValid({required String? value}) {
    if (value == null || value.trim().toString().isEmpty) {
      return "Please enter Bank Name";
    } else if (value.trim().length < 2) {
      return "Bank Name Must be more than 2 characters";
    } else {
      return null;
    }
  }
}
