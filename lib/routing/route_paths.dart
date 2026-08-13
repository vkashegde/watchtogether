abstract final class RoutePaths {
  static const String home = '/';
  static const String roomPattern = '/room/:roomId';

  static String roomPath(String roomId) => '/room/$roomId';
}
