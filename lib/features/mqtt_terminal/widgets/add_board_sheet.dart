import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../logic/mac_address.dart';
import '../models/mqtt_device.dart';
import 'labeled_field.dart';
import 'sheet_header.dart';

/// Opens the "Add board" sheet. Returns the board to save, or null when
/// cancelled.
Future<MqttDevice?> showAddBoardSheet(BuildContext context) =>
    showCupertinoModalPopup<MqttDevice>(
      context: context,
      builder: (_) => const AddBoardSheet(),
    );

/// MAC address (validated as you type, any separator accepted) and an
/// optional name.
class AddBoardSheet extends StatefulWidget {
  const AddBoardSheet({super.key});

  @override
  State<AddBoardSheet> createState() => _AddBoardSheetState();
}

class _AddBoardSheetState extends State<AddBoardSheet> {
  final _mac = TextEditingController();
  final _name = TextEditingController();

  /// Show the format error only after the user typed something.
  bool _touched = false;

  String? get _normalized => MacAddress.normalize(_mac.text);

  @override
  void dispose() {
    _mac.dispose();
    _name.dispose();
    super.dispose();
  }

  void _save() {
    final mac = _normalized;
    if (mac == null) return;
    Navigator.of(context).pop(MqttDevice(mac: mac, name: _name.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final valid = _normalized != null;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: CupertinoPopupSurface(
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SheetHeader(
                  title: l10n.addBoard,
                  actionLabel: l10n.saveAndConnect,
                  onAction: valid ? _save : null,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      LabeledField(
                        label: l10n.macAddress,
                        error: _touched && !valid ? l10n.invalidMac : null,
                        field: Directionality(
                          textDirection: TextDirection.ltr,
                          child: CupertinoTextField(
                            controller: _mac,
                            autofocus: true,
                            placeholder: 'AA:BB:CC:DD:EE:FF',
                            style: monoStyle(size: 17, color: colors.onSurface),
                            autocorrect: false,
                            enableSuggestions: false,
                            textCapitalization: TextCapitalization.characters,
                            textInputAction: TextInputAction.next,
                            clearButtonMode: OverlayVisibilityMode.editing,
                            onChanged: (_) => setState(() => _touched = true),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      LabeledField(
                        label: l10n.boardName,
                        field: CupertinoTextField(
                          controller: _name,
                          placeholder: l10n.boardNameHint,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _save(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
