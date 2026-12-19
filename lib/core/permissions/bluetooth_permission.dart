import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_constants.dart';
import '../storage/preferences_provider.dart';

/// Shared by BLE and Bluetooth Classic.
final bluetoothPermissionProvider = Provider<BluetoothPermission>(
  (ref) => BluetoothPermission(ref.read(sharedPreferencesProvider)),
);

/// Handles a tap on "Allow access". Screens never ask by themselves: they
/// only check whether access was already granted.
class BluetoothPermission {
  const BluetoothPermission(this._prefs);

  final SharedPreferences _prefs;

  static const _channel = MethodChannel('electronics/permissions');

  /// Runs [request], which shows the system dialog. If the system no longer
  /// shows it (the user declined before), opens the app's settings instead.
  Future<void> ask(Future<void> Function() request) async {
    final asked = _prefs.getBool(PrefsKeys.bluetoothPermissionAsked) ?? false;
    if (asked && !await _canAskAgain()) return _openSettings();
    await _prefs.setBool(PrefsKeys.bluetoothPermissionAsked, true);
    await request();
  }

  static bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Apple platforms show the dialog only once.
  Future<bool> _canAskAgain() async =>
      _isAndroid &&
      (await _channel.invokeMethod<bool>('canAskBluetooth') ?? false);

  Future<void> _openSettings() async {
    if (_isAndroid) {
      await _channel.invokeMethod<void>('openAppSettings');
    } else {
      await launchUrl(Uri.parse('app-settings:'));
    }
  }
}
