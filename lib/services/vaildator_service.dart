abstract class FieldValidator {
  String? validate(String? value);
}
class EmailValidator extends FieldValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your email';
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Enter a valid email address';
    return null;
  }
}

class PasswordValidator extends FieldValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < 8) return 'Password must be at least 8 characters';
    final letterRegex = RegExp(r'[A-Za-z]');
    if (!letterRegex.hasMatch(value)) return 'Password must contain at least one letter';
    return null;
  }
}

class EgyptianPhoneValidator extends FieldValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your phone number';
    final egyptPhoneRegex = RegExp(r'^(010|011|012|015)\d{8}$');
    if (!egyptPhoneRegex.hasMatch(value)) {
      return 'Enter a valid Egyptian phone number';
    }
    return null;
  }
}
class EgyptianNationalIdValidator extends FieldValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your national ID';
    }

    // Must be exactly 14 digits
    if (!RegExp(r'^\d{14}$').hasMatch(value)) {
      return 'National ID must be 14 digits';
    }

    // Extract fields
    int century = int.parse(value[0]);
    // int year = int.parse(value.substring(1, 3));
    int month = int.parse(value.substring(3, 5));
    int day = int.parse(value.substring(5, 7));
    int governorate = int.parse(value.substring(7, 9));

    // Validate century: 2 = 1900s, 3 = 2000s
    if (century != 2 && century != 3) {
      return 'Invalid century in national ID';
    }

    // Validate month
    if (month < 1 || month > 12) {
      return 'Invalid month in national ID';
    }

    // Validate day
    if (day < 1 || day > 31) {
      return 'Invalid day in national ID';
    }

    // Valid Egyptian governorate codes
    const validGovCodes = {
      01, 02, 03, 04, 11, 12, 13, 14, 15, 16, 17,
      18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29,
      31, 32, 33, 34, 35, 88 // 88 = Foreign
    };

    if (!validGovCodes.contains(governorate)) {
      return 'Invalid governorate code in national ID';
    }

    return null; // Valid!
  }
}
