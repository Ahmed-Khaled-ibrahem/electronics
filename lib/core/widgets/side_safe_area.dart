import 'package:cupertino_ui/cupertino_ui.dart';

import '../extensions/context_extensions.dart';

/// Keeps a page clear of system UI at the sides of the screen: the camera
/// cutout of a phone in landscape, and the side status bar of foldables such
/// as iPhone Duo, which is there in portrait too and on one side only.
///
/// `iosPage` wraps every route in it, so screens only handle top and bottom.
class SideSafeArea extends StatelessWidget {
  const SideSafeArea({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.colors.surface,
      child: SafeArea(top: false, bottom: false, child: child),
    );
  }
}
