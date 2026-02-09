import 'exceptions.dart';
import 'failures.dart';

/// Global error handler: maps exceptions to failures and handles reporting.
class ErrorHandler {
  Failure handle(Object error, [StackTrace? stackTrace]) {
    if (error is AppException) {
      if (error is NetworkException) return NetworkFailure(error.message);
      if (error is ServerException) return ServerFailure(error.message);
      if (error is CacheException) return CacheFailure(error.message);
      return ServerFailure(error.message);
    }
    return ServerFailure(error.toString());
  }
}
