import 'package:cupertino_ui/cupertino_ui.dart';

import '../../extensions/context_extensions.dart';
import '../models/terminal_status.dart';
import 'status_pill.dart';

/// Navigation bar title of a terminal: device name over its status.
class TerminalTitle extends StatelessWidget {
  const TerminalTitle({super.key, required this.name, required this.status});

  final String name;
  final TerminalStatus status;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.titleMedium,
        ),
        StatusPill(status: status),
      ],
    );
  }
}
