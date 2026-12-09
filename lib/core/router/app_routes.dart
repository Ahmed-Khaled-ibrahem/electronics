/// Route paths and names. Navigate by name: `context.pushNamed(AppRoutes.settings)`.
abstract final class AppRoutes {
  static const String home = 'home';
  static const String settings = 'settings';
  static const String calculators = 'calculators';
  static const String reference = 'reference';
  static const String referenceFolder = 'referenceFolder';
  static const String referenceItem = 'referenceItem';
  static const String ble = 'ble';
  static const String bleSession = 'bleSession';
  static const String classic = 'classic';
  static const String classicSession = 'classicSession';

  static const String homePath = '/';
  static const String settingsPath = 'settings'; // child of home → /settings
  static const String calculatorsPath = 'calculators';
  static const String referencePath = 'reference';
  static const String referenceFolderPath =
      'folder/:folderId'; // /reference/folder/pinouts
  static const String referenceItemPath =
      'item/:itemId'; // /reference/item/esp32
  static const String blePath = 'ble';
  static const String bleSessionPath =
      'device/:deviceId'; // /ble/device/<id>?name=ESP32-UART
  static const String classicPath = 'classic';
  static const String classicSessionPath =
      'device/:address'; // /classic/device/<mac>?name=HC-05
}
