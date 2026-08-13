import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:watch_together/app.dart';
import 'package:watch_together/core/di/injection_container.dart';
import 'package:watch_together/core/network/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Path-based URLs (`/room/<id>`) instead of the default `/#/room/<id>` —
  // room links need to be shareable as plain URLs.
  usePathUrlStrategy();
  await SupabaseService.initialize();
  await initDependencies();
  runApp(const WatchTogetherApp());
}
