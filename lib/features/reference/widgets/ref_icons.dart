import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// Icon keys usable in `folders.yaml` (`icon: developer_board`).
///
/// A fixed map (instead of looking icons up by name) keeps icon-font tree
/// shaking working. Add an entry here to offer a new icon to content authors.
const Map<String, IconData> refIcons = {
  'folder': Symbols.folder_rounded,
  'developer_board': Symbols.developer_board_rounded,
  'memory': Symbols.memory_rounded,
  'category': Symbols.category_rounded,
  'sensors': Symbols.sensors_rounded,
  'schema': Symbols.schema_rounded,
  'logic': Symbols.join_inner_rounded,
  'chip': Symbols.memory_alt_rounded,
  'protocol': Symbols.swap_calls_rounded,
  'cable': Symbols.cable_rounded,
  'bolt': Symbols.bolt_rounded,
  'book': Symbols.menu_book_rounded,
  'lightbulb': Symbols.lightbulb_rounded,
  'tune': Symbols.tune_rounded,
  'wifi': Symbols.wifi_rounded,
  'bluetooth': Symbols.bluetooth_rounded,
  'motor': Symbols.settings_rounded,
  'battery': Symbols.battery_full_rounded,
  'display': Symbols.monitor_rounded,
  'tools': Symbols.handyman_rounded,
};

IconData refIcon(String key) => refIcons[key] ?? Symbols.folder_rounded;
