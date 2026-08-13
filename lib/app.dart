import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_together/core/theme/app_theme.dart';
import 'package:watch_together/routing/app_router.dart';

class WatchTogetherApp extends StatefulWidget {
  const WatchTogetherApp({super.key});

  @override
  State<WatchTogetherApp> createState() => _WatchTogetherAppState();
}

class _WatchTogetherAppState extends State<WatchTogetherApp> {
  // `late final` on State, not a local inside build(): rebuilding the app
  // widget must never construct a new GoRouter, which would silently
  // reset the navigation stack.
  late final GoRouter _router = buildAppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'WatchTogether',
      debugShowCheckedModeBanner: false,
      // Single dark theme, deliberately — see AppTheme's doc comment.
      theme: AppTheme.dark,
      routerConfig: _router,
    );
  }
}
