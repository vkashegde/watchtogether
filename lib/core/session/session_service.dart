import 'package:watch_together/core/utils/result.dart';

/// Owns anonymous identity. A watch-together room needs *some* stable
/// user id to attribute host/participant/message/reaction rows to, but
/// the product has no accounts.
///
/// Abstracted as an interface (like every repository in this app) rather
/// than depending on [SupabaseSessionService] directly, so `HomeCubit`/
/// `RoomCubit` tests can substitute a fake without touching a real
/// Supabase client.
abstract class SessionService {
  String? get currentUserId;

  Future<Result<String>> ensureSignedIn();
}
