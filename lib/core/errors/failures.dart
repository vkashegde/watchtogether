import 'package:equatable/equatable.dart';

/// Base type for all domain-level failures.
///
/// Failures are the *only* error currency allowed above the data layer.
/// Datasources may throw whatever their SDK throws ([AuthException],
/// [PostgrestException], socket errors, ...); the repository
/// implementation is the single seam that translates those into one of
/// these sealed variants. Everything above the repository (use cases,
/// cubits, widgets) only ever deals with [Failure].
sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// The Supabase Auth request completed but was rejected.
final class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

/// A Postgres/PostgREST call failed (RLS rejection, constraint violation,
/// ...) but wasn't a "no such row" case — see [NotFoundFailure] for that.
final class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// No usable network connection, timeout, or DNS failure.
final class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// A lookup by id (e.g. a room code) found no matching row.
final class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

/// Anything that doesn't fit the categories above. Kept deliberately rare —
/// if this starts showing up often, it means a new Failure subtype is
/// needed, not that call sites should start branching on `message` strings.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}
