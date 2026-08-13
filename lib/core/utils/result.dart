import 'package:watch_together/core/errors/failures.dart';

/// A `Result<T>` is either a [Success] carrying `T` or a [ResultError]
/// carrying a [Failure]. This replaces throwing exceptions across
/// architecture boundaries: a repository's signature
/// (`Future<Result<Room>>`) tells you at a glance that it can fail, and
/// the compiler forces every call site to handle both branches via
/// [ResultX.when] — no forgotten try/catch, no silently swallowed errors.
sealed class Result<T> {
  const Result();

  const factory Result.success(T data) = Success<T>;

  const factory Result.failure(Failure failure) = ResultError<T>;
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

final class ResultError<T> extends Result<T> {
  const ResultError(this.failure);

  final Failure failure;
}

extension ResultX<T> on Result<T> {
  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is ResultError<T>;

  /// Exhaustively unwraps the result. The switch is checked by the
  /// compiler against the sealed [Result] hierarchy, so adding a third
  /// variant later would fail to compile everywhere this isn't handled.
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) {
    return switch (this) {
      Success<T>(:final data) => success(data),
      ResultError<T>(failure: final f) => failure(f),
    };
  }
}
