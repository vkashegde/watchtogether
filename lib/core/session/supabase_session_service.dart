import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:watch_together/core/errors/failures.dart';
import 'package:watch_together/core/session/session_service.dart';
import 'package:watch_together/core/utils/result.dart';

/// Supabase's anonymous auth gives every browser a real `auth.users` row
/// (so RLS's `auth.uid()` keeps working unmodified) without ever showing
/// a login screen. `supabase_flutter` persists the anonymous session in
/// the browser's local storage automatically, so reloading the tab
/// reuses the same identity instead of minting a new guest on every page
/// load.
class SupabaseSessionService implements SessionService {
  SupabaseSessionService(this._client);

  final SupabaseClient _client;

  @override
  String? get currentUserId => _client.auth.currentUser?.id;

  @override
  Future<Result<String>> ensureSignedIn() async {
    final existingId = currentUserId;
    if (existingId != null) return Result.success(existingId);

    try {
      final response = await _client.auth.signInAnonymously();
      final userId = response.user?.id;
      if (userId == null) {
        return const Result.failure(
          AuthFailure('Anonymous sign-in did not return a user.'),
        );
      }
      return Result.success(userId);
    } on AuthException catch (e) {
      return Result.failure(AuthFailure(e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }
}
