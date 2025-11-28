class Failure {
  final String message;
  final StackTrace? stack;

  Failure(this.message, [this.stack]);

  @override
  String toString() => "Failure: $message";
}

class NetworkFailure extends Failure {
  NetworkFailure(super.message, [super.stack]);
}

class CacheFailure extends Failure {
  CacheFailure(super.message, [super.stack]);
}
