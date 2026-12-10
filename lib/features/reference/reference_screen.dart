import 'package:cupertino_ui/cupertino_ui.dart';

import '../../core/content/content_home_view.dart';
import '../../core/content/models/ref_folder.dart';
import '../../core/extensions/context_extensions.dart';

/// Reference home: pinouts, components, ICs, protocols… All content comes
/// from `assets/reference/` (see its README); Learn has its own home.
class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) => ContentHomeView(
    section: RefFolder.sectionReference,
    title: context.l10n.reference,
    searchHint: context.l10n.referenceSearchHint,
  );
}
