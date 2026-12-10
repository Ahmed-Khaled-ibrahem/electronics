import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../data/reference_repository.dart';
import 'image_viewer_page.dart';

/// An image referenced from content. `images/x.svg` resolves to the bundled
/// `assets/reference/images/x.svg`; `http(s)` URLs load from the network.
/// SVGs are tinted with the text color so line drawings work in dark mode.
class RefImage extends StatelessWidget {
  const RefImage({super.key, required this.src, this.alt, this.height});

  final String src;
  final String? alt;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final isNetwork = src.startsWith('http://') || src.startsWith('https://');
    final path = isNetwork || src.startsWith('assets/')
        ? src
        : '${ReferenceRepository.root}/$src';
    final color = context.colors.onSurface;
    final h = height ?? 160.h;
    Widget error(BuildContext _, Object _, StackTrace? _) =>
        Icon(CupertinoIcons.photo, color: context.colors.outline);

    // Bundled photos and circuit drawings: full width at their own aspect
    // ratio, on white (they are drawn for a white page), tap to zoom.
    if (!isNetwork && height == null && !path.toLowerCase().endsWith('.svg')) {
      return Semantics(
        label: alt,
        image: true,
        button: true,
        child: GestureDetector(
          onTap: () => ImageViewerPage.open(context, path, alt),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(maxHeight: 360.h),
            padding: EdgeInsets.all(AppSizes.sm.r),
            decoration: BoxDecoration(
              color: CupertinoColors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
              border: Border.all(color: context.colors.outlineVariant),
            ),
            child: Image.asset(path, fit: BoxFit.contain, errorBuilder: error),
          ),
        ),
      );
    }

    final Widget image = path.toLowerCase().endsWith('.svg')
        ? (isNetwork
              ? SvgPicture.network(
                  path,
                  height: h,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                )
              : SvgPicture.asset(
                  path,
                  height: h,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  errorBuilder: error,
                ))
        : (isNetwork
              ? Image.network(path, height: h, errorBuilder: error)
              : Image.asset(path, height: h, errorBuilder: error));

    return Semantics(
      label: alt,
      image: true,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSizes.lg.r),
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
          border: Border.all(color: context.colors.outlineVariant),
        ),
        child: Center(child: image),
      ),
    );
  }
}
