import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'error_reporting.dart';

/// Reports every provider that throws or emits an error (a content file
/// that fails to load, a broken parser, ...). The screens still show their
/// own friendly error state; this only makes sure the failure is logged.
final class ErrorProviderObserver extends ProviderObserver {
  const ErrorProviderObserver();

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    final provider = context.provider;
    ErrorReporting.report(
      error,
      stackTrace,
      where: provider.name ?? provider.runtimeType.toString(),
    );
  }
}
