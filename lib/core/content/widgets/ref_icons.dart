import 'package:cupertino_ui/cupertino_ui.dart';

/// Icon keys usable in `folders.yaml` (`icon: developer_board`).
///
/// A fixed map (instead of looking icons up by name) keeps icon-font tree
/// shaking working. Add an entry here to offer a new icon to content authors.
const Map<String, IconData> refIcons = {
  'folder': CupertinoIcons.folder,
  'developer_board': CupertinoIcons.rectangle_3_offgrid,
  'memory': CupertinoIcons.square_grid_3x2,
  'category': CupertinoIcons.square_stack_3d_up,
  'sensors': CupertinoIcons.antenna_radiowaves_left_right,
  'schema': CupertinoIcons.flowchart,
  'logic': CupertinoIcons.circle_lefthalf_fill,
  'chip': CupertinoIcons.cube,
  'protocol': CupertinoIcons.arrow_2_squarepath,
  'cable': CupertinoIcons.link,
  'bolt': CupertinoIcons.bolt,
  'book': CupertinoIcons.book,
  'lightbulb': CupertinoIcons.lightbulb,
  'tune': CupertinoIcons.slider_horizontal_3,
  'wifi': CupertinoIcons.wifi,
  'bluetooth': CupertinoIcons.bluetooth,
  'motor': CupertinoIcons.gear,
  'battery': CupertinoIcons.battery_full,
  'display': CupertinoIcons.desktopcomputer,
  'tools': CupertinoIcons.wrench,
  'code': CupertinoIcons.chevron_left_slash_chevron_right,
  'cloud': CupertinoIcons.cloud,
};

IconData refIcon(String key) => refIcons[key] ?? CupertinoIcons.folder;
