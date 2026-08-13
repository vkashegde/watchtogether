/// Compile-time environment configuration.
///
/// Values are injected via `--dart-define-from-file=env/dev.json` so that
/// secrets never live in source control and never get bundled as a web
/// asset. Missing Supabase values fail fast at startup instead of
/// surfacing as a confusing network error later. [liveKitUrl] is allowed
/// to be empty — the media feature treats that as "not configured yet"
/// rather than a startup error, since Phase 1 ships without LiveKit Cloud
/// credentials.
class EnvConfig {
  const EnvConfig._();

  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );
  static const String liveKitUrl = String.fromEnvironment('LIVEKIT_URL');

  static void assertConfigured() {
    if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
      throw StateError(
        'Missing Supabase configuration. Run with:\n'
        '  flutter run -d chrome --dart-define-from-file=env/dev.json',
      );
    }
  }
}
