// Base exception class for application exceptions
class AppExceptions implements Exception {
  final _message;
  final _prefix;

  // Constructor for AppExceptions
  AppExceptions([this._message, this._prefix]);

  // Overrides toString method to format exception message
  @override
  String toString() {
    return '$_prefix$_message';
  }
}

/// Exception for errors during data fetching
class FetchDataException extends AppExceptions {
  FetchDataException([String? message])
      : super(message, 'Error During Communication');
}

/// Exception for bad requests
class BadRequestException extends AppExceptions {
  BadRequestException([String? message]) : super(message, 'Invalid Request');
}

/// Exception for unauthorized requests
class UnauthorizedException extends AppExceptions {
  UnauthorizedException([String? message])
      : super(message, 'Unauthorized Request');
}

/// Exception for invalid input
class InvalidInputException extends AppExceptions {
  InvalidInputException([String? message]) : super(message, 'Invalid Input');
}
