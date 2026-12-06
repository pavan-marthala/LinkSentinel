import 'package:material_ui/material_ui.dart';

import 'check_platforms.dart';
import 'dimens.dart';

extension SizedContext on BuildContext {
  double get pixelsPerInch =>
      PlatformChecker.isAndroid() || PlatformChecker.isIOS() ? 150 : 96;

  bool get isLandscape =>
      MediaQuery.orientationOf(this) == Orientation.landscape;

  bool get isPortrait => MediaQuery.orientationOf(this) == Orientation.portrait;

  Size get sizePx => MediaQuery.sizeOf(this);

  double get widthPx => sizePx.width;

  double get heightPx => sizePx.height;

  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  EdgeInsets get padding => MediaQuery.paddingOf(this);

  bool get isVerySmallScreen => heightPx <= 600;

  bool get isSmallScreen => heightPx >= 600 && heightPx <= 800;

  bool get isMediumScreen => heightPx >= 800 && heightPx < 1200;

  bool get isMobile => widthPx < 600;

  bool get isTablet => widthPx >= 600 && widthPx < 1024;

  bool get isDesktop => widthPx >= 1024;

  Size get sizeInches {
    final pxSize = sizePx;
    return Size(pxSize.width / pixelsPerInch, pxSize.height / pixelsPerInch);
  }

  double get widthInches => sizeInches.width;

  double get heightInches => sizeInches.height;

  double widthPct(double fraction) => fraction * widthPx;

  double heightPct(double fraction) => fraction * heightPx;

  double get appMediaQuerySmallSizeWidth {
    if (MediaQuery.of(this).size.width > Dimens.mediumDeviceBreakPoint) {
      return Dimens.mediumDeviceBreakPoint;
    }
    return MediaQuery.of(this).size.width;
  }

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
