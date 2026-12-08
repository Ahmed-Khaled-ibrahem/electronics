import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/section_header.dart';
import 'settings_button.dart';

/// "Features" title with the settings gear at the end of the row.
class FeaturesHeader extends StatelessWidget {
  const FeaturesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionHeader(
      title: context.l10n.featuresTitle,
      trailing: const SettingsButton(),
    ).slideIn(index: 4);
  }
}
