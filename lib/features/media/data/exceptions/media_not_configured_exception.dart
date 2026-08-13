/// Thrown by `MediaRepository.connectToRoom` when there's no LiveKit URL
/// and/or access token available yet. Not a bug — the correct, finished
/// behavior for a phase that ships without LiveKit Cloud credentials.
class MediaNotConfiguredException implements Exception {
  const MediaNotConfiguredException();

  @override
  String toString() =>
      'Media is not configured: missing LIVEKIT_URL or an access token.';
}
