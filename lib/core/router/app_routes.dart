/// Route paths and names. Navigate by name: `context.pushNamed(AppRoutes.settings)`.
abstract final class AppRoutes {
  static const String home = 'home';
  static const String settings = 'settings';

  static const String homePath = '/';
  static const String settingsPath = 'settings'; // child of home → /settings
}
