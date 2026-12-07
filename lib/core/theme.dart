import 'package:flutter/material.dart';

/// Design tokens sampled from BieCuiLe 1.0.6 (Windows, light theme).
abstract final class LcbColors {
  static const page = Color(0xFFF5F5F7);
  static const surface = Color(0xFFFFFFFF);
  static const primary = Color(0xFF7B68EE);
  static const primaryDim = Color(0xFF9186C2);
  static const primaryContainer = Color(0xFFE7E5F0);
  static const onPrimaryContainer = primaryDim;
  static const text = Color(0xFF1C1C1E);
  /// Slightly darker than [textTertiary]: the sidebar's group captions sample
  /// as #98989D, while settings captions really are #B0B0B6.
  static const sidebarLabel = Color(0xFF98989D);
  static const textSecondary = Color(0xFF8A8A8F);
  static const textTertiary = Color(0xFFB0B0B6);
  static const divider = Color(0xFFE9E9EC);
  static const searchFill = Color(0xFFEFEFF2);
  static const scoreGreen = Color(0xFF00B51D);
  static const hover = Color(0xFFEDECF2);

  // Settings surfaces, sampled from the original.
  //
  // Note the inversion against the sidebar: the page is pure white and the
  // grouped cards are the grey element (#F6F6F8), not the other way round.
  static const card = Color(0xFFF6F6F8);
  static const cardDivider = Color(0xFFF0F0F3);
  static const topBarBorder = Color(0xFFE5E5EA);
  static const chevron = Color(0xFFC7C7CC);
  static const switchOff = Color(0xFFE2E2E2);

  /// Group captions, row subtitles, trailing values and chevrons inside the
  /// settings list all sample as #6E6E73 -- noticeably darker than the
  /// sidebar's captions, so they get their own token instead of reusing
  /// [textSecondary].
  static const settingsQuiet = Color(0xFF6E6E73);

  /// The version line under the settings list samples lighter than the row
  /// captions: #B3B3B6.
  static const settingsVersion = Color(0xFFB3B3B6);

  /// Apple system palette used by the settings icons.
  static const sysIndigo = Color(0xFF5856D6);
  static const sysOrange = Color(0xFFFF9500);
  static const sysGreen = Color(0xFF34C759);
  static const sysBlue = Color(0xFF007AFF);
  static const sysPink = Color(0xFFFF2D55);
  static const sysPurple = Color(0xFFAF52DE);
  static const sysTeal = Color(0xFF32ADE6);
  static const sysGray = Color(0xFF8E8E93);
  static const sysBlueDark = Color(0xFF3478F6);

  /// One-off violet the original uses for AI 大模型; it is not in the system
  /// palette, so it does not belong next to sysPurple.
  static const sysViolet = Color(0xFF8E5CF7);

  /// 联系我们 uses QQ's blue; sysRed is kept for other error callouts.
  static const sysRed = Color(0xFFFF3B30);
  static const sysSky = Color(0xFF12B7F5);
}

abstract final class LcbMetrics {
  static const sidebarWidth = 224.0;
  static const headerHeight = 60.0;

  /// Content gutter, measured: the first card starts at 272 screen / 264 content.
  static const pagePadding = 40.0;
  static const settingsPaddingLeft = 40.0;
  static const settingsPaddingRight = 40.0;

  /// A 411dp phone had only 331dp of content with the desktop 40px gutter,
  /// which turned poster rails into ~45px slivers and crushed the detail hero.
  /// The bottom-nav breakpoint is the single source of truth for "phone".
  static const pagePaddingPhone = 16.0;
  static const settingsPaddingPhone = 16.0;

  static double pagePaddingFor(double width) =>
      width < 600 ? pagePaddingPhone : pagePadding;

  static double settingsPaddingFor(double width) =>
      width < 600 ? settingsPaddingPhone : settingsPaddingLeft;

  static double settingsPaddingRightFor(double width) =>
      width < 600 ? settingsPaddingPhone : settingsPaddingRight;
  static const contentMaxWidth = 1600.0;

  /// Vertical poster card, measured 196x294 (exactly 2:3) with an 18px gutter.
  static const posterWidth = 196.0;
  static const posterGap = 18.0;
  static const cardRadius = 12.0;
  static const settingsCardRadius = 14.0;

  /// Row box excluding the 1px divider under it. Six rows plus five dividers
  /// span 417px in the original (90..507), i.e. 69.5 per row in total.
  static const settingsRowHeight = 68.5;

  /// Rows without a subtitle collapse to this: the 关于 card measures 62px on
  /// its single-line rows against 68.5 for the two-line rows beside them.
  static const settingsRowCompactHeight = 62.0;
  static const chipRadius = 6.0;

  /// Hero height is adaptive: min(contentWidth * 0.37, windowHeight * 0.54).
  /// Fitted against 1920x1040 (561) and 1400x900 (430).
  static const heroWidthFactor = 0.37;
  static const heroHeightFactor = 0.549;
}

abstract final class LcbText {
  static const display = 'LcbSerif';
  static const body = 'Microsoft YaHei UI';
}

ThemeData buildBclTheme({
  double fontScale = 1.0,
  String? fontFamily,
}) {
  final bodyFont = fontFamily?.trim().isNotEmpty == true
      ? fontFamily!.trim()
      : LcbText.body;
  final scheme = ColorScheme.fromSeed(
    seedColor: LcbColors.primary,
    brightness: Brightness.light,
  ).copyWith(
    primary: LcbColors.primary,
    onPrimary: Colors.white,
    primaryContainer: LcbColors.primaryContainer,
    onPrimaryContainer: LcbColors.onPrimaryContainer,
    surface: LcbColors.surface,
    onSurface: LcbColors.text,
    outlineVariant: LcbColors.divider,
  );

  TextStyle body(double size, FontWeight weight, Color color, {double? height, double? spacing}) =>
      TextStyle(
        fontFamily: bodyFont,
        fontSize: size * fontScale,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: spacing,
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: LcbColors.surface,
    canvasColor: LcbColors.surface,
    dividerColor: LcbColors.divider,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    hoverColor: LcbColors.hover,
    fontFamily: bodyFont,
    textTheme: TextTheme(
      displayLarge: body(40, FontWeight.w600, LcbColors.text, height: 1.15),
      displayMedium: body(34, FontWeight.w600, LcbColors.text, height: 1.15),
      displaySmall: body(28, FontWeight.w600, LcbColors.text, height: 1.2),
      titleLarge: body(18, FontWeight.w600, LcbColors.text, height: 1.3),
      titleMedium: body(15, FontWeight.w600, LcbColors.text, height: 1.3),
      titleSmall: body(13, FontWeight.w500, LcbColors.text, height: 1.3),
      bodyLarge: body(14, FontWeight.w400, LcbColors.text, height: 1.45),
      bodyMedium: body(13, FontWeight.w400, LcbColors.text, height: 1.45),
      bodySmall: body(12, FontWeight.w400, LcbColors.textSecondary, height: 1.4),
      labelLarge: body(13, FontWeight.w600, LcbColors.text),
      labelMedium: body(11.5, FontWeight.w500, LcbColors.textSecondary, spacing: 0.2),
      labelSmall: body(11, FontWeight.w500, LcbColors.textSecondary, spacing: 0.4),
    ),
    scrollbarTheme: ScrollbarThemeData(
      // Deliberately wider than the platform default for easier dragging;
      // radius, color and margin still follow Flutter's desktop defaults
      // (the original's native bar). The thumb fades in while scrolling,
      // matching the original's on-demand scrollbar.
      thickness: WidgetStateProperty.all(12),
    ),
  );
}

/// Serif family used by the original for section and hero headlines.
TextStyle serifStyle(
  double size, {
  FontWeight weight = FontWeight.w600,
  Color color = LcbColors.text,
  double? height,
}) =>
    TextStyle(
      fontFamily: LcbText.display,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
