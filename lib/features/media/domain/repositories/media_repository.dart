import 'package:watch_together/features/media/domain/entities/media_connection_state.dart';

/// The LiveKit integration boundary. No implementation here ever imports
/// `livekit_client` — only the concrete `data/` implementation does — so
/// presentation code can depend on this interface without ever touching
/// LiveKit types directly.
abstract class MediaRepository {
  Stream<MediaConnectionState> get connectionState;

  /// Whether the room currently has a live host video track available to
  /// subscribe to.
  Stream<bool> get isHostStreaming;

  /// [token] is a LiveKit access token for [identity] in [roomId].
  /// Minting one requires the project's API secret, which can't safely
  /// live in a Flutter web build — that's a small next-phase signing
  /// service. Until a token is available, implementations should surface
  /// [MediaConnectionState.unconfigured] rather than attempting to
  /// connect.
  Future<void> connectToRoom({
    required String roomId,
    required String identity,
    String? token,
  });

  Future<void> disconnect();

  Future<void> publishHostStream();

  Future<void> stopHostStream();

  Future<void> setMuted(bool muted);
}
