import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const primary = Color(0xFF6366F1);
  static const primaryDark = Color(0xFF818CF8);
  static const secondary = Color(0xFF8B5CF6);
  static const background = Color(0xFFF8FAFC);
  static const surface = Color(0xFFFFFFFF);
  static const onSurface = Color(0xFF0F172A);
  static const muted = Color(0xFF94A3B8);
  static const border = Color(0xFFE2E8F0);
  static const success = Color(0xFF10B981);
  static const errorColor = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);

  static const categoryColors = {
    'food': Color(0xFFF97316),
    'bills': Color(0xFF3B82F6),
    'travel': Color(0xFF10B981),
    'toiletries': Color(0xFFA855F7),
    'entertainment': Color(0xFFEC4899),
    'health': Color(0xFF06B6D4),
    'shopping': Color(0xFF84CC16),
    'savings': Color(0xFF6366F1),
  };

  static const _categoryGradients = {
    'food': [Color(0xFFF97316), Color(0xFFFB923C)],
    'bills': [Color(0xFF3B82F6), Color(0xFF60A5FA)],
    'travel': [Color(0xFF10B981), Color(0xFF34D399)],
    'toiletries': [Color(0xFFA855F7), Color(0xFFC084FC)],
    'entertainment': [Color(0xFFEC4899), Color(0xFFF472B6)],
    'health': [Color(0xFF06B6D4), Color(0xFF22D3EE)],
    'shopping': [Color(0xFF84CC16), Color(0xFFA3E635)],
    'savings': [Color(0xFF6366F1), Color(0xFF818CF8)],
  };

  static const categoryIcons = {
    'food': Icons.restaurant_rounded,
    'bills': Icons.receipt_long_rounded,
    'travel': Icons.directions_car_rounded,
    'toiletries': Icons.soap_rounded,
    'entertainment': Icons.movie_rounded,
    'health': Icons.favorite_rounded,
    'shopping': Icons.shopping_bag_rounded,
    'savings': Icons.savings_rounded,
  };

  static Color categoryColor(String name) =>
      categoryColors[name.toLowerCase()] ?? primary;

  static IconData categoryIcon(String name) =>
      categoryIcons[name.toLowerCase()] ?? Icons.category_rounded;

  static List<Color> categoryGradient(String name) {
    final g = _categoryGradients[name.toLowerCase()];
    return g ?? [primary, secondary];
  }

  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2)),
    BoxShadow(color: Color(0x06000000), blurRadius: 24, offset: Offset(0, 8)),
  ];

  static ThemeData get light => _buildTheme(Brightness.light);
  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final base = ThemeData(useMaterial3: true);

    final bgColor = isDark ? const Color(0xFF0F172A) : background;
    final surfaceColor = isDark ? const Color(0xFF1E293B) : surface;
    final onSurfaceColor = isDark ? const Color(0xFFF1F5F9) : onSurface;
    final mutedColor = isDark ? const Color(0xFF64748B) : muted;
    final borderColor = isDark ? const Color(0xFF334155) : border;
    final primaryColor = isDark ? primaryDark : primary;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondary,
      onSecondary: Colors.white,
      error: errorColor,
      onError: Colors.white,
      surface: surfaceColor,
      onSurface: onSurfaceColor,
      surfaceContainerHighest:
          isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
      outline: borderColor,
    );

    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      headlineLarge: GoogleFonts.inter(
          fontSize: 28, fontWeight: FontWeight.w700, color: onSurfaceColor),
      headlineMedium: GoogleFonts.inter(
          fontSize: 22, fontWeight: FontWeight.w700, color: onSurfaceColor),
      titleLarge: GoogleFonts.inter(
          fontSize: 18, fontWeight: FontWeight.w700, color: onSurfaceColor),
      titleMedium: GoogleFonts.inter(
          fontSize: 16, fontWeight: FontWeight.w600, color: onSurfaceColor),
      titleSmall: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w600, color: onSurfaceColor),
      bodyLarge: GoogleFonts.inter(fontSize: 15, color: onSurfaceColor),
      bodyMedium: GoogleFonts.inter(fontSize: 14, color: onSurfaceColor),
      bodySmall: GoogleFonts.inter(fontSize: 12, color: mutedColor),
      labelLarge: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.1),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bgColor,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceColor,
        foregroundColor: onSurfaceColor,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        shadowColor: Colors.black12,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.inter(
            fontSize: 18, fontWeight: FontWeight.w700, color: onSurfaceColor),
        iconTheme: IconThemeData(color: onSurfaceColor),
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle:
              GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          textStyle:
              GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: bgColor,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: borderColor)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: borderColor)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: primaryColor, width: 2)),
        labelStyle: GoogleFonts.inter(fontSize: 14, color: mutedColor),
        hintStyle: GoogleFonts.inter(fontSize: 14, color: mutedColor),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceColor,
        elevation: 8,
        shadowColor: Colors.black26,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: GoogleFonts.inter(
            fontSize: 18, fontWeight: FontWeight.w700, color: onSurfaceColor),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            isDark ? const Color(0xFF334155) : const Color(0xFF0F172A),
        contentTextStyle: GoogleFonts.inter(fontSize: 14, color: Colors.white),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerTheme: DividerThemeData(color: borderColor, thickness: 1),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }
}
