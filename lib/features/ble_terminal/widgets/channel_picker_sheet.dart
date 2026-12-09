import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:universal_ble/universal_ble.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../logic/uart_profiles.dart';
import '../models/uart_channel.dart';

/// `0000ffe1-0000-1000-8000-00805f9b34fb` → `FFE1`; custom UUIDs unchanged.
String shortUuid(String uuid) {
  final match = RegExp(r'^0000([0-9a-f]{4})-0000-1000-8000-00805f9b34fb$')
      .firstMatch(uuid);
  return (match?.group(1) ?? uuid).toUpperCase();
}

Future<void> showChannelPicker(
  BuildContext context, {
  required List<BleService> services,
  required UartChannel? current,
  required ValueChanged<UartChannel> onSelected,
}) {
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (_) => ChannelPickerSheet(
      services: services,
      current: current,
      onSelected: onSelected,
    ),
  );
}

/// Bottom sheet listing every characteristic; the user marks one to receive
/// from (notify/indicate) and one to send to (write).
class ChannelPickerSheet extends StatefulWidget {
  const ChannelPickerSheet({
    super.key,
    required this.services,
    required this.current,
    required this.onSelected,
  });

  final List<BleService> services;
  final UartChannel? current;
  final ValueChanged<UartChannel> onSelected;

  @override
  State<ChannelPickerSheet> createState() => _ChannelPickerSheetState();
}

typedef _Ref = ({String service, BleCharacteristic char});

class _ChannelPickerSheetState extends State<ChannelPickerSheet> {
  _Ref? _rx;
  _Ref? _tx;

  late final List<_Ref> _all = [
    for (final s in widget.services)
      for (final c in s.characteristics)
        if (isNotifiable(c) || isWritable(c)) (service: s.uuid, char: c),
  ];

  @override
  void initState() {
    super.initState();
    final cur = widget.current;
    if (cur != null) {
      _rx = _all
          .where(
            (r) =>
                r.service == cur.notifyService && r.char.uuid == cur.notifyChar,
          )
          .firstOrNull;
      _tx = _all
          .where(
            (r) =>
                r.service == cur.writeService && r.char.uuid == cur.writeChar,
          )
          .firstOrNull;
    }
  }

  void _done() {
    final rx = _rx;
    final tx = _tx;
    if (rx == null || tx == null) return;
    widget.onSelected(
      channelFor(
        notifyService: rx.service,
        notify: rx.char,
        writeService: tx.service,
        write: tx.char,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final media = MediaQuery.of(context);

    return CupertinoPopupSurface(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: media.size.height * 0.75),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 8, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.chooseChannel,
                        style: context.textTheme.titleMedium,
                      ),
                    ),
                    CupertinoButton(
                      onPressed: _rx != null && _tx != null ? _done : null,
                      child: Text(
                        l10n.done,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  l10n.chooseChannelHint,
                  style: context.textTheme.bodySmall.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: _all.length,
                  separatorBuilder: (_, _) => Container(
                    height: 0.5,
                    margin: const EdgeInsetsDirectional.only(start: 20),
                    color: colors.outlineVariant,
                  ),
                  itemBuilder: (context, i) {
                    final ref = _all[i];
                    return _CharacteristicRow(
                      reference: ref,
                      isRx: _rx == ref,
                      isTx: _tx == ref,
                      onRx: isNotifiable(ref.char)
                          ? () => setState(() => _rx = ref)
                          : null,
                      onTx: isWritable(ref.char)
                          ? () => setState(() => _tx = ref)
                          : null,
                    ).slideIn(index: i);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CharacteristicRow extends StatelessWidget {
  const _CharacteristicRow({
    required this.reference,
    required this.isRx,
    required this.isTx,
    required this.onRx,
    required this.onTx,
  });

  final _Ref reference;
  final bool isRx;
  final bool isTx;
  final VoidCallback? onRx;
  final VoidCallback? onTx;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final props = reference.char.properties.map((p) => p.name).join(' · ');
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
      child: Row(
        children: [
          Expanded(
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shortUuid(reference.char.uuid),
                    style: monoStyle(size: 14, color: colors.onSurface),
                  ),
                  Text(
                    '${shortUuid(reference.service)}  ·  $props',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelSmall.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          _RoleToggle(
            label: context.l10n.receiveChannel,
            selected: isRx,
            onTap: onRx,
          ),
          const SizedBox(width: 6),
          _RoleToggle(
            label: context.l10n.sendChannel,
            selected: isTx,
            onTap: onTx,
          ),
        ],
      ),
    );
  }
}

/// Small pill that animates between outlined and filled.
class _RoleToggle extends StatelessWidget {
  const _RoleToggle({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.normal,
        curve: AppCurves.standard,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? colors.primary : null,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: enabled ? colors.primary : colors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: context.textTheme.labelSmall.copyWith(
            fontWeight: FontWeight.w600,
            color: selected
                ? colors.onPrimary
                : enabled
                ? colors.primary
                : colors.outline,
          ),
        ),
      ),
    );
  }
}
