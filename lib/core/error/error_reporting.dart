import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// Crash and error reporting through Sentry.
///
/// On in release and profile builds. Off in debug, so layout errors while
/// developing don't flood the project; to test it in debug run
/// `flutter run --dart-define=SENTRY_IN_DEBUG=true`.
/// A different project can be used with `--dart-define=SENTRY_DSN=...`.
///
/// Once started, Sentry catches by itself: Flutter framework errors
/// (`FlutterError.onError`), uncaught async errors
/// (`PlatformDispatcher.onError`) and native crashes on Android/iOS/macOS.
/// The user never sees them: in release a widget that fails to build
/// renders nothing instead of the grey error box.
abstract final class ErrorReporting {
  /// The DSN only allows sending events; it is not a secret.
  static const _dsn = String.fromEnvironment(
    'SENTRY_DSN',
    defaultValue: 'https://6ed17e2a7b57889f7bad8aa8edf72534@o4512577930199040.ingest.de.sentry.io/4512577984725072',
  );
  static const _inDebug = bool.fromEnvironment('SENTRY_IN_DEBUG');

  static bool get enabled => _dsn.isNotEmpty && (!kDebugMode || _inDebug);

  /// Starts Sentry (when a DSN is set) and then runs [app].
  static Future<void> init(FutureOr<void> Function() app) async {
    if (kReleaseMode) ErrorWidget.builder = (_) => const SizedBox.shrink();

    if (kDebugMode) {
      debugPrint(
        enabled ? 'Sentry: ON (debug test mode)' : 'Sentry: OFF in debug. Run with --dart-define=SENTRY_IN_DEBUG=true to test.',
      );
    }
    if (!enabled) {
      await app();
      return;
    }
    await SentryFlutter.init((options) {
      options
        ..dsn = _dsn
        ..environment = kReleaseMode ? 'production' : 'development'
        // Privacy: no IP address, user data or screenshots.
        ..sendDefaultPii = false
        ..attachScreenshot = false
        // Performance tracing on 10% of sessions keeps the quota low.
        ..tracesSampleRate = 0.1
        // In a debug test, log each send to the console.
        ..debug = kDebugMode;
    }, appRunner: app);
  }

  /// Logs an error that the app handled (the user saw no failure) but
  /// that a developer should know about.
  static void report(Object error, StackTrace? stackTrace, {String? where}) {
    if (kDebugMode) {
      debugPrint('Reported error${where == null ? '' : ' in $where'}: $error');
    }
    if (!enabled) return;
    Sentry.captureException(
      error,
      stackTrace: stackTrace,
      withScope: where == null ? null : (scope) => scope.setTag('where', where),
    ).ignore();
  }
}
