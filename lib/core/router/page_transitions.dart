import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../widgets/side_safe_area.dart';

/// Native iOS page: slides in from the trailing edge, parallax on the
/// previous page, and the edge swipe-back gesture. Follows RTL automatically.
Page<void> iosPage(GoRouterState state, Widget child) {
  return CupertinoPage<void>(
    key: state.pageKey,
    name: state.name,
    child: SideSafeArea(child: child),
  );
}
