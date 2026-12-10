import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/animations/app_animations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/terminal/widgets/setup_steps_card.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_icon_button.dart';
import '../../core/widgets/app_sliver_nav_bar.dart';
import 'mqtt_providers.dart';
import 'widgets/broker_sheet.dart';
import 'widgets/public_data_note.dart';
import 'widgets/saved_boards_section.dart';

/// MQTT terminal home: the public-data warning, saved boards (by ESP32 MAC
/// address) and setup steps. The nav-bar button edits the broker.
class MqttTerminalScreen extends ConsumerWidget {
  const MqttTerminalScreen({super.key});

  Future<void> _editBroker(BuildContext context, WidgetRef ref) async {
    final broker = await showBrokerSheet(
      context,
      current: ref.read(mqttBrokerProvider),
    );
    if (broker != null) ref.read(mqttBrokerProvider.notifier).set(broker);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final padding = pageHorizontalPadding(context);
    final broker = ref.watch(mqttBrokerProvider);

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          AppSliverNavBar(
            title: l10n.mqttTerminal,
            trailing: AppIconButton(
              icon: const Icon(CupertinoIcons.gear),
              semanticLabel: l10n.broker,
              onPressed: () => _editBroker(context, ref),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              padding,
              AppSizes.sm.h,
              padding,
              AppSizes.xxxl.h,
            ),
            sliver: SliverList.list(
              children: [
                const PublicDataNote().slideIn(),
                AppSizes.lg.verticalSpace,
                const SavedBoardsSection().slideIn(index: 1),
                AppSizes.sm.verticalSpace,
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    l10n.brokerValue('${broker.host}:${broker.port}'),
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                AppSizes.xl.verticalSpace,
                SetupStepsCard(
                  steps: [l10n.mqttStep1, l10n.mqttStep2, l10n.mqttStep3],
                  guideItemId: 'mqtt-esp32',
                ).slideIn(index: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
