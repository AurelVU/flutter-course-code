// Sealed Failure hierarchy — domain-level errors with no leakage of
// `DioException` or `SocketException` into the BLoC.
//
// Lesson 5.3.

sealed class Failure {
  const Failure(this.message);
  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

final class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}
