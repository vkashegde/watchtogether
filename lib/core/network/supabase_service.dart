import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:watch_together/core/config/env_config.dart';

/// Thin wrapper around Supabase's own singleton client.
///
/// [Supabase.initialize] must run once before anything touches
/// [Supabase.instance.client] (main.dart owns that call, before
/// `runApp`). Everything downstream — datasources, DI — depends on the
/// *interface* [SupabaseClient] exported here rather than reaching for
/// `Supabase.instance.client` inline, so a datasource's constructor
/// signature alone documents "this talks to Supabase" and can be handed a
/// fake client in a test without touching a global singleton.
class SupabaseService {
  const SupabaseService._();

  static Future<void> initialize() async {
    EnvConfig.assertConfigured();
    await Supabase.initialize(
      url: EnvConfig.supabaseUrl,
      publishableKey: EnvConfig.supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
