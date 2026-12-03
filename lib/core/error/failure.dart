import 'package:equatable/equatable.dart';

/// Domain-level error returned from repositories / use cases.
sealed class Failure extends Equatable {
  const Failure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {this.field});

  /// Which form field the failure belongs to (e.g. `email`, `password`).
  final String? field;

  @override
  List<Object?> get props => [message, field];
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class ConflictFailure extends Failure {
  const ConflictFailure(super.message);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Something went wrong']);
}
