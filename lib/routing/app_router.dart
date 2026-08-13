import 'package:go_router/go_router.dart';
import 'package:watch_together/features/home/presentation/pages/home_page.dart';
import 'package:watch_together/features/room/presentation/pages/room_page.dart';
import 'package:watch_together/routing/route_paths.dart';

/// No redirect/auth-gate logic — anonymous sign-in happens lazily inside
/// [HomeCubit]/[RoomCubit] the moment it's actually needed, not as a
/// route guard blocking navigation up front.
GoRouter buildAppRouter() {
  return GoRouter(
    initialLocation: RoutePaths.home,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: RoutePaths.roomPattern,
        builder: (context, state) => RoomPage(roomId: state.pathParameters['roomId']!),
      ),
    ],
  );
}
