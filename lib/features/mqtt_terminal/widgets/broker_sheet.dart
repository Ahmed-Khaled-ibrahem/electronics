import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/extensions/context_extensions.dart';
import '../models/mqtt_broker.dart';
import 'labeled_field.dart';
import 'sheet_header.dart';

/// Opens the broker settings. Returns the new broker, or null when
/// cancelled.
Future<MqttBroker?> showBrokerSheet(
  BuildContext context, {
  required MqttBroker current,
}) => showCupertinoModalPopup<MqttBroker>(
  context: context,
  builder: (_) => BrokerSheet(current: current),
);

/// Host, TCP port and WebSocket port of the MQTT broker.
class BrokerSheet extends StatefulWidget {
  const BrokerSheet({super.key, required this.current});

  final MqttBroker current;

  @override
  State<BrokerSheet> createState() => _BrokerSheetState();
}

class _BrokerSheetState extends State<BrokerSheet> {
  late final _host = TextEditingController(text: widget.current.host);
  late final _port = TextEditingController(text: '${widget.current.port}');
  late final _wsPort = TextEditingController(text: '${widget.current.wsPort}');

  @override
  void dispose() {
    _host.dispose();
    _port.dispose();
    _wsPort.dispose();
    super.dispose();
  }

  static int? _parsePort(String text) {
    final port = int.tryParse(text.trim());
    return port != null && port > 0 && port < 65536 ? port : null;
  }

  MqttBroker? get _broker {
    final host = _host.text.trim();
    final port = _parsePort(_port.text);
    final wsPort = _parsePort(_wsPort.text);
    if (host.isEmpty || host.contains(' ') || port == null || wsPort == null) {
      return null;
    }
    return MqttBroker(host: host, port: port, wsPort: wsPort);
  }

  void _useDefault() {
    const d = MqttBroker.fallback;
    setState(() {
      _host.text = d.host;
      _port.text = '${d.port}';
      _wsPort.text = '${d.wsPort}';
    });
  }

  Widget _portField(TextEditingController controller) => CupertinoTextField(
    controller: controller,
    keyboardType: TextInputType.number,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(5),
    ],
    onChanged: (_) => setState(() {}),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final broker = _broker;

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
                  title: l10n.broker,
                  actionLabel: l10n.save,
                  onAction: broker == null
                      ? null
                      : () => Navigator.of(context).pop(broker),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        LabeledField(
                          label: l10n.brokerHost,
                          field: CupertinoTextField(
                            controller: _host,
                            placeholder: MqttBroker.fallback.host,
                            keyboardType: TextInputType.url,
                            autocorrect: false,
                            enableSuggestions: false,
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                        const SizedBox(height: 16),
                        LabeledField(
                          label: l10n.brokerPort,
                          field: _portField(_port),
                        ),
                        const SizedBox(height: 16),
                        LabeledField(
                          label: l10n.brokerWsPort,
                          field: _portField(_wsPort),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    l10n.brokerHint,
                    style: context.textTheme.bodySmall.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                CupertinoButton(
                  onPressed: _useDefault,
                  child: Text(l10n.useDefaultBroker),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
