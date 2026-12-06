import 'app_exception.dart';
import 'failure.dart';

class ErrorMapper {
  static Failure mapToFailure(dynamic error) {
    if (error is ServerException) {
      return ServerFailure(error.message);
    } else if (error is NetworkException) {
      return NetworkFailure(error.message);
    } else if (error is AuthenticationException) {
      return AuthFailure(error.message);
    } else if (error is ValidationException) {
      return ValidationFailure(error.message);
    } else if (error is CacheException) {
      return CacheFailure(error.message);
    } else {
      return UnknownFailure(error.toString());
    }
  }

  static String mapToMessage(Failure failure) {
    return failure.message;
  }
}
