import 'package:cupertino_ui/cupertino_ui.dart';

import '../../core/content/content_home_view.dart';
import '../../core/content/models/ref_folder.dart';
import '../../core/extensions/context_extensions.dart';

/// Learn home: beginner lessons (the `section: learn` folders of
/// `assets/reference/folders.yaml`), adapted from the Arduino Documentation.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) => ContentHomeView(
    section: RefFolder.sectionLearn,
    title: context.l10n.learn,
    searchHint: context.l10n.learnSearchHint,
  );
}
