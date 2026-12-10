import 'package:cupertino_ui/cupertino_ui.dart';

/// Full-screen, pinch-to-zoom view of a bundled raster image (circuits and
/// schematics are often too detailed for the article width).
class ImageViewerPage extends StatelessWidget {
  const ImageViewerPage({super.key, required this.path, this.alt});

  final String path;
  final String? alt;

  static Future<void> open(BuildContext context, String path, String? alt) =>
      Navigator.of(context, rootNavigator: true).push(
        CupertinoPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => ImageViewerPage(path: path, alt: alt),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.white,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.white,
        brightness: Brightness.light,
        middle: alt == null || alt!.isEmpty ? null : Text(alt!, maxLines: 1),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).pop(),
          child: const Icon(CupertinoIcons.xmark),
        ),
      ),
      child: SafeArea(
        child: InteractiveViewer(
          maxScale: 5,
          child: Center(
            child: Semantics(
              label: alt,
              image: true,
              child: Image.asset(path, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }
}
