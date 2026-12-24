import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ArcRep Design System — "VOLT BEAST"
///
/// Near-black canvas, electric volt-lime as the primary energy color and a
/// hot blaze-orange accent. Headlines are condensed ALL-CAPS (Bebas Neue),
/// numbers are bold condensed (Oswald) and body copy is clean (Inter).
class AppTheme {
  AppTheme._();

  // ══════════════════════════════════════════════════════════════════════════
  // CORE ENERGY PALETTE
  // ══════════════════════════════════════════════════════════════════════════

  /// Electric volt — the signature ArcRep color on dark surfaces.
  static const Color volt = Color(0xFFC6FF00);
  static const Color voltDeep = Color(0xFF9BD100);
  /// High-contrast athletic green — crisp on white AND dark surfaces.
  static const Color voltInk = Color(0xFF008A36);

  /// Hot blaze orange — intensity, fire, PRs.
  static const Color blaze = Color(0xFFFF5A1F);
  static const Color blazeDeep = Color(0xFFE63E00);

  /// Supporting accents.
  static const Color ember = Color(0xFFFFB800); // gold / trophies
  static const Color pulse = Color(0xFFFF2D55); // heart / alerts
  static const Color surge = Color(0xFF00E5FF); // hydration / cool stats

  // ══════════════════════════════════════════════════════════════════════════
  // BACKWARD COMPATIBILITY ALIASES (used across screens on both themes)
  // ══════════════════════════════════════════════════════════════════════════

  static const Color primaryGreen = voltInk; // readable on white & dark
  static const Color accentOrange = blaze; // warning / energy
  static const Color errorRed = pulse;
  static const Color secondaryBlue = Color(0xFF0088A8);
  static const Color primaryBlue = voltInk;

  // ══════════════════════════════════════════════════════════════════════════
  // LIGHT PALETTE (secondary mode — high-contrast athletic green on bright paper)
  // ══════════════════════════════════════════════════════════════════════════

  static const Color primary = voltInk;
  static const Color primaryLight = Color(0xFF22C55E);
  static const Color primaryDark = Color(0xFF006828);
  static const Color primaryContainer = Color(0xFFDCFCE7);
  static const Color onPrimaryContainer = Color(0xFF052E16);

  static const Color secondary = blaze;
  static const Color secondaryLight = Color(0xFFFF8A5C);
  static const Color secondaryContainer = Color(0xFFFFE4D9);
  static const Color onSecondaryContainer = Color(0xFF5C1A00);

  static const Color success = voltInk;
  static const Color successContainer = Color(0xFFDCFCE7);
  static const Color warning = blaze;
  static const Color warningContainer = Color(0xFFFFE4D9);
  static const Color error = pulse;
  static const Color errorContainer = Color(0xFFFFE0E6);

  static const Color background = Color(0xFFF4F5F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFEDEEE8);
  static const Color surfaceContainer = Color(0xFFE4E6DE);
  static const Color surfaceContainerHigh = Color(0xFFD8DBD0);

  static const Color onBackground = Color(0xFF0B0C0E);
  static const Color onSurface = Color(0xFF0B0C0E);
  static const Color onSurfaceVariant = Color(0xFF4A4D52);
  static const Color outline = Color(0xFFBFC2B8);
  static const Color outlineVariant = Color(0xFFDDE0D6);

  static const Color shadow = Color(0x14000000);
  static const Color shadowMedium = Color(0x1F000000);
  static const Color shadowStrong = Color(0x33000000);

  // ══════════════════════════════════════════════════════════════════════════
  // DARK PALETTE (default — the arena)
  // ══════════════════════════════════════════════════════════════════════════

  static const Color darkBackground = Color(0xFF09090B);
  static const Color darkSurface = Color(0xFF131418);
  static const Color darkSurfaceVariant = Color(0xFF1B1D22);
  static const Color darkSurfaceContainer = Color(0xFF24272D);
  static const Color darkSurfaceContainerHigh = Color(0xFF30333A);

  static const Color darkOnBackground = Color(0xFFF5F7F0);
  static const Color darkOnSurface = Color(0xFFF5F7F0);
  static const Color darkOnSurfaceVariant = Color(0xFF9DA1A8);
  static const Color darkOutline = Color(0xFF34373E);
  static const Color darkOutlineVariant = Color(0xFF23252B);

  static const Color darkShadow = Color(0x66000000);
  static const Color darkShadowMedium = Color(0x80000000);
  static const Color darkShadowStrong = Color(0x99000000);

  static const Color darkPrimary = volt;
  static const Color darkPrimaryLight = Color(0xFFDBFF66);
  static const Color darkPrimaryDark = voltDeep;
  static const Color darkPrimaryContainer = Color(0xFF2A3600);
  static const Color darkOnPrimaryContainer = Color(0xFFE6FF99);
  static const Color darkSecondary = blaze;
  static const Color darkSecondaryContainer = Color(0xFF4A1A06);
  static const Color darkSuccess = volt;
  static const Color darkWarning = blaze;
  static const Color darkError = pulse;

  static const Color darkPrimaryGreen = volt;
  static const Color darkAccentOrange = blaze;
  static const Color darkErrorRed = pulse;
  static const Color darkSecondaryBlue = surge;
  static const Color darkPrimaryBlue = volt;

  // ══════════════════════════════════════════════════════════════════════════
  // GRADIENTS & GLOWS
  // ══════════════════════════════════════════════════════════════════════════

  /// Volt → lime-yellow. Primary CTAs & hero accents.
  static const LinearGradient voltGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE4FF3A), volt, voltDeep],
  );

  /// Blaze → pulse. Intensity, streaks, PRs.
  static const LinearGradient fireGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [ember, blaze, pulse],
  );

  /// Dark hero card backdrop with a volt tint in the corner.
  static const LinearGradient arenaGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E2410), Color(0xFF131418), Color(0xFF0E0F12)],
    stops: [0.0, 0.55, 1.0],
  );

  static List<BoxShadow> glow(Color color, {double strength = 0.45, double blur = 24}) => [
        BoxShadow(
          color: color.withValues(alpha: strength),
          blurRadius: blur,
          spreadRadius: -4,
          offset: const Offset(0, 8),
        ),
      ];

  // ══════════════════════════════════════════════════════════════════════════
  // TYPOGRAPHY HELPERS
  // ══════════════════════════════════════════════════════════════════════════

  /// Condensed ALL-CAPS headline style (Bebas Neue).
  static TextStyle display(double size, {Color? color, double letterSpacing = 1.0}) =>
      GoogleFonts.bebasNeue(
        fontSize: size,
        color: color,
        letterSpacing: letterSpacing,
        height: 1.0,
      );

  /// Bold condensed numeric style (Oswald) for stats.
  static TextStyle stat(double size, {Color? color, FontWeight weight = FontWeight.w700}) =>
      GoogleFonts.oswald(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: 1.05,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  // ══════════════════════════════════════════════════════════════════════════
  // SPACING & RADIUS TOKENS
  // ══════════════════════════════════════════════════════════════════════════

  static const double space1 = 4.0;
  static const double space2 = 8.0;
  static const double space3 = 12.0;
  static const double space4 = 16.0;
  static const double space5 = 20.0;
  static const double space6 = 24.0;
  static const double space7 = 28.0;
  static const double space8 = 32.0;
  static const double space10 = 40.0;
  static const double space12 = 48.0;
  static const double space16 = 64.0;

  static const double radiusXs = 6.0;
  static const double radiusSm = 10.0;
  static const double radiusMd = 16.0;
  static const double radiusLg = 20.0;
  static const double radiusXl = 28.0;
  static const double radiusFull = 999.0;

  // ══════════════════════════════════════════════════════════════════════════
  // TEXT THEMES
  // ══════════════════════════════════════════════════════════════════════════

  static TextTheme _buildTextTheme({required bool isDark}) {
    final fg = isDark ? darkOnBackground : onBackground;
    final fgMedium = isDark ? darkOnSurfaceVariant : onSurfaceVariant;
    final fgMuted = isDark ? const Color(0xFF6C7078) : const Color(0xFF7A7D82);

    TextStyle head(double size, {double ls = 0.8}) =>
        GoogleFonts.bebasNeue(fontSize: size, color: fg, letterSpacing: ls, height: 1.05);
    TextStyle body(double size, FontWeight w, Color c, {double ls = 0.1, double h = 1.45}) =>
        GoogleFonts.inter(fontSize: size, fontWeight: w, color: c, letterSpacing: ls, height: h);

    return TextTheme(
      displayLarge: head(64, ls: 1.5),
      displayMedium: head(52, ls: 1.2),
      displaySmall: head(42, ls: 1.0),
      headlineLarge: head(36),
      headlineMedium: head(30),
      headlineSmall: head(26),
      titleLarge: head(24, ls: 1.0),
      titleMedium: body(16, FontWeight.w700, fg, h: 1.4),
      titleSmall: body(14, FontWeight.w600, fgMedium),
      bodyLarge: body(16, FontWeight.w400, fg, h: 1.5),
      bodyMedium: body(14, FontWeight.w400, fgMedium),
      bodySmall: body(12, FontWeight.w400, fgMuted, ls: 0.2),
      labelLarge: body(14, FontWeight.w800, fg, ls: 0.8),
      labelMedium: body(12, FontWeight.w700, fgMedium, ls: 0.6),
      labelSmall: body(11, FontWeight.w700, fgMuted, ls: 0.8),
    );
  }

  static TextTheme _buildDataTextTheme({required bool isDark}) {
    final fg = isDark ? darkOnBackground : onBackground;
    final fgMedium = isDark ? darkOnSurfaceVariant : onSurfaceVariant;
    return TextTheme(
      displayLarge: stat(24, color: fg),
      displayMedium: stat(18, color: fg, weight: FontWeight.w600),
      displaySmall: stat(14, color: fg, weight: FontWeight.w600),
      headlineMedium: stat(12, color: fgMedium, weight: FontWeight.w500),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // THEMES
  // ══════════════════════════════════════════════════════════════════════════

  static ThemeData get lightTheme => _build(isDark: false);
  static ThemeData get darkTheme => _build(isDark: true);

  static ThemeData _build({required bool isDark}) {
    final bg = isDark ? darkBackground : background;
    final surf = isDark ? darkSurface : surface;
    final surfVar = isDark ? darkSurfaceVariant : surfaceVariant;
    final surfCont = isDark ? darkSurfaceContainer : surfaceContainer;
    final surfHigh = isDark ? darkSurfaceContainerHigh : surfaceContainerHigh;
    final fg = isDark ? darkOnSurface : onSurface;
    final fgVar = isDark ? darkOnSurfaceVariant : onSurfaceVariant;
    final line = isDark ? darkOutline : outline;
    final lineVar = isDark ? darkOutlineVariant : outlineVariant;
    // Dark mode uses electric volt (#C6FF00) on near-black; light mode uses
    // high-contrast athletic green (#008A36) so green text/icons never merge
    // into white backgrounds.
    final schemePrimary = isDark ? volt : voltInk;
    final onSchemePrimary = isDark ? darkBackground : Colors.white;

    final colorScheme = ColorScheme(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: schemePrimary,
      onPrimary: onSchemePrimary,
      primaryContainer: isDark ? darkPrimaryContainer : primaryContainer,
      onPrimaryContainer: isDark ? darkOnPrimaryContainer : onPrimaryContainer,
      secondary: blaze,
      onSecondary: Colors.white,
      secondaryContainer: isDark ? darkSecondaryContainer : secondaryContainer,
      onSecondaryContainer: isDark ? const Color(0xFFFFD2BF) : onSecondaryContainer,
      tertiary: isDark ? surge : const Color(0xFF0091A8),
      onTertiary: darkBackground,
      tertiaryContainer: isDark ? const Color(0xFF00363D) : const Color(0xFFD5F8FF),
      onTertiaryContainer: isDark ? const Color(0xFFB3F3FF) : const Color(0xFF00363D),
      error: pulse,
      onError: Colors.white,
      errorContainer: isDark ? const Color(0xFF4A0A17) : errorContainer,
      onErrorContainer: isDark ? const Color(0xFFFFB3C1) : const Color(0xFF5C0016),
      surface: surf,
      onSurface: fg,
      onSurfaceVariant: fgVar,
      surfaceContainerLowest: bg,
      surfaceContainerLow: surf,
      surfaceContainer: surfVar,
      surfaceContainerHigh: surfCont,
      surfaceContainerHighest: surfHigh,
      outline: line,
      outlineVariant: lineVar,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: isDark ? darkOnSurface : darkSurface,
      onInverseSurface: isDark ? darkBackground : darkOnSurface,
      inversePrimary: isDark ? voltInk : volt,
    );

    final textTheme = _buildTextTheme(isDark: isDark);
    final dataTextTheme = _buildDataTextTheme(isDark: isDark);

    final ctaStyle = GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.w900,
      letterSpacing: 1.2,
    );
    final buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd));

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      canvasColor: bg,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,

      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: fg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.bebasNeue(fontSize: 30, letterSpacing: 1.4, color: fg),
        iconTheme: IconThemeData(color: fg, size: 24),
        actionsIconTheme: IconThemeData(color: fg, size: 24),
      ),

      cardTheme: CardThemeData(
        color: surf,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
          side: BorderSide(color: lineVar),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: schemePrimary,
          foregroundColor: onSchemePrimary,
          disabledBackgroundColor: surfCont,
          disabledForegroundColor: fgVar,
          elevation: 0,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: buttonShape,
          textStyle: ctaStyle,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: schemePrimary,
          foregroundColor: onSchemePrimary,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: buttonShape,
          textStyle: ctaStyle,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: fg,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          side: BorderSide(color: schemePrimary.withValues(alpha: 0.65), width: 1.5),
          shape: buttonShape,
          textStyle: ctaStyle,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: schemePrimary,
          textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w800, letterSpacing: 0.6),
          shape: buttonShape,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: fg),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfVar,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: lineVar),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: lineVar),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: isDark ? volt : onBackground, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: pulse),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: pulse, width: 2),
        ),
        labelStyle: GoogleFonts.inter(color: fgVar, fontWeight: FontWeight.w500),
        floatingLabelStyle: GoogleFonts.inter(
          color: isDark ? volt : onBackground,
          fontWeight: FontWeight.w700,
        ),
        hintStyle: GoogleFonts.inter(color: fgVar.withValues(alpha: 0.7)),
        prefixIconColor: fgVar,
        suffixIconColor: fgVar,
      ),

      chipTheme: ChipThemeData(
        backgroundColor: surfVar,
        selectedColor: schemePrimary,
        disabledColor: surfCont,
        side: BorderSide(color: lineVar),
        labelStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: fg),
        secondaryLabelStyle:
            GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: onSchemePrimary),
        checkmarkColor: onSchemePrimary,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusFull)),
      ),

      dividerTheme: DividerThemeData(color: lineVar, thickness: 1, space: 1),

      listTileTheme: ListTileThemeData(
        iconColor: fgVar,
        textColor: fg,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
        titleTextStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: fg),
        subtitleTextStyle: GoogleFonts.inter(fontSize: 13, color: fgVar),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? const Color(0xFF0E0F12) : surf,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 72,
        indicatorColor: schemePrimary,
        indicatorShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? onSchemePrimary : fgVar, size: 24);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.inter(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w900 : FontWeight.w600,
            letterSpacing: 0.6,
            color: selected ? schemePrimary : fgVar,
          );
        }),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surf,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: surf,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusXl)),
        ),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: surf,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusXl),
          side: BorderSide(color: lineVar),
        ),
        titleTextStyle: GoogleFonts.bebasNeue(fontSize: 28, letterSpacing: 1.2, color: fg),
        contentTextStyle: GoogleFonts.inter(fontSize: 14, color: fgVar, height: 1.5),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? darkSurfaceContainer : darkSurface,
        contentTextStyle:
            GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: darkOnSurface),
        actionTextColor: volt,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          side: BorderSide(color: volt.withValues(alpha: 0.35)),
        ),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: schemePrimary,
        foregroundColor: onSchemePrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        extendedTextStyle: ctaStyle,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
      ),

      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? schemePrimary : surfVar,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? onSchemePrimary : fg,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: lineVar)),
          textStyle: WidgetStatePropertyAll(
            GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 0.4),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
          ),
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? onSchemePrimary : fgVar,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? schemePrimary : surfCont,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? schemePrimary : line,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? schemePrimary : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(onSchemePrimary),
        side: BorderSide(color: line, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusXs)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? schemePrimary : line,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: schemePrimary,
        inactiveTrackColor: surfCont,
        thumbColor: schemePrimary,
        overlayColor: schemePrimary.withValues(alpha: 0.18),
        valueIndicatorColor: schemePrimary,
        valueIndicatorTextStyle:
            GoogleFonts.oswald(color: onSchemePrimary, fontWeight: FontWeight.w700),
        trackHeight: 6,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: schemePrimary,
        linearTrackColor: surfCont,
        circularTrackColor: surfCont,
        linearMinHeight: 8,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: onSchemePrimary,
        unselectedLabelColor: fgVar,
        indicator: BoxDecoration(
          color: schemePrimary,
          borderRadius: BorderRadius.circular(radiusFull),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 0.6),
        unselectedLabelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: darkSurfaceContainer,
          borderRadius: BorderRadius.circular(radiusSm),
          border: Border.all(color: volt.withValues(alpha: 0.4)),
        ),
        textStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: darkOnSurface),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        waitDuration: const Duration(milliseconds: 500),
      ),

      extensions: <ThemeExtension<dynamic>>[
        _DataTextThemeExtension(dataTextTheme),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// THEME EXTENSIONS
// ════════════════════════════════════════════════════════════════════════════

class _DataTextThemeExtension extends ThemeExtension<_DataTextThemeExtension> {
  final TextTheme dataTextTheme;

  const _DataTextThemeExtension(this.dataTextTheme);

  @override
  _DataTextThemeExtension copyWith({TextTheme? dataTextTheme}) {
    return _DataTextThemeExtension(dataTextTheme ?? this.dataTextTheme);
  }

  @override
  _DataTextThemeExtension lerp(ThemeExtension<_DataTextThemeExtension>? other, double t) {
    if (other is! _DataTextThemeExtension) return this;
    return _DataTextThemeExtension(TextTheme.lerp(dataTextTheme, other.dataTextTheme, t));
  }
}

extension DataTextTheme on BuildContext {
  TextTheme get dataTextTheme =>
      Theme.of(this).extension<_DataTextThemeExtension>()?.dataTextTheme ??
      Theme.of(this).textTheme;
}
