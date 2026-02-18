/// Base Failure class
abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'İnternet bağlantınızı kontrol edin']);
}

class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure(super.message, [this.statusCode]);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Oturum süresi doldu']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Veri okuma hatası']);
}

class UnknownFailure extends Failure {
  final Object error;
  UnknownFailure(this.error) : super(error.toString());
}
