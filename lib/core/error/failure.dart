/// Failure codes for UI-side l10n mapping.
enum FailureCode {
  network,
  auth,
  cache,
  server,
  unknown,
}

/// Base Failure class
abstract class Failure {
  final String message;
  final FailureCode code;
  const Failure(this.message, {this.code = FailureCode.unknown});

  @override
  String toString() => message;
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network error'])
      : super(code: FailureCode.network);
}

class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure(super.message, [this.statusCode])
      : super(code: FailureCode.server);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Auth failure'])
      : super(code: FailureCode.auth);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache failure'])
      : super(code: FailureCode.cache);
}

class UnknownFailure extends Failure {
  final Object error;
  UnknownFailure(this.error)
      : super(error.toString(), code: FailureCode.unknown);
}
