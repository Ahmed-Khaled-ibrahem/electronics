/// Route paths and names. Navigate by name: `context.pushNamed(AppRoutes.settings)`.
abstract final class AppRoutes {
  static const String home = 'home';
  static const String settings = 'settings';
  static const String calculators = 'calculators';
  static const String reference = 'reference';
  static const String learn = 'learn';
  static const String contentFolder = 'contentFolder';
  static const String contentItem = 'contentItem';
  static const String ble = 'ble';
  static const String bleSession = 'bleSession';
  static const String gamepad = 'gamepad';
  static const String gamepadSession = 'gamepadSession';
  static const String classic = 'classic';
  static const String classicSession = 'classicSession';
  static const String mqtt = 'mqtt';
  static const String mqttSession = 'mqttSession';

  static const String homePath = '/';
  static const String settingsPath = 'settings'; // child of home → /settings
  static const String calculatorsPath = 'calculators';
  static const String referencePath = 'reference';
  static const String learnPath = 'learn';
  // Folders and articles of both Reference and Learn (see core/content/).
  static const String contentFolderPath = 'folder/:folderId'; // /folder/pinouts
  static const String contentItemPath = 'article/:itemId'; // /article/esp32
  static const String blePath = 'ble';
  static const String bleSessionPath =
      'device/:deviceId'; // /ble/device/<id>?name=ESP32-UART
  static const String gamepadPath = 'gamepad';
  static const String gamepadSessionPath =
      'device/:deviceId'; // /gamepad/device/<id>?name=ESP32-Gamepad
  static const String classicPath = 'classic';
  static const String classicSessionPath =
      'device/:address'; // /classic/device/<mac>?name=HC-05
  static const String mqttPath = 'mqtt';
  static const String mqttSessionPath =
      'device/:mac'; // /mqtt/device/AABBCCDDEEFF?name=Garage
}
