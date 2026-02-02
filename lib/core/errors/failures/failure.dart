abstract class Failure {
  final String message;
  const Failure({required this.message});
}

class ApiFailure extends Failure {
  ApiFailure({required super.message});
}

class RandomFailure extends Failure {
  RandomFailure({required super.message});
}

class FirebaseFailure extends Failure {
  FirebaseFailure({required super.message});
}
