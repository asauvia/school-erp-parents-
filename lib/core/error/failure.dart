import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([String message = 'Server failure']) : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'Please check your internet connection']) : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache failure']) : super(message);
}

class AuthFailure extends Failure {
  const AuthFailure([String message = 'Invalid email or password']) : super(message);
}

class ValidationFailure extends Failure {
  const ValidationFailure([String message = 'Validation failure']) : super(message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([String message = 'Requested resource not found']) : super(message);
}

class UnknownFailure extends Failure {
  const UnknownFailure([String message = 'An unexpected error occurred']) : super(message);
}
