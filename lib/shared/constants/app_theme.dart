import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Devotional Color Palette
  static const Color saffron = Color(0xFFFF9933);
  static const Color deepMaroon = Color(0xFF5A0F1B);
  static const Color gold = Color(0xFFD4AF37);
  static const Color cream = Color(0xFFFFF8E7);
  static const Color darkCream = Color(0xFFFFF0D5);
  static const Color lightSaffron = Color(0xFFFFB866);
  static const Color lightGold = Color(0xFFE8C870);
  static const Color darkMaroon = Color(0xFF3D0A12);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color green = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFF4CAF50);
  static const Color orange = Color(0xFFFF9800);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color darkGrey = Color(0xFF616161);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [deepMaroon, Color(0xFF8B1538)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient saffronGradient = LinearGradient(
    colors: [saffron, lightSaffron],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [gold, lightGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient creamGradient = LinearGradient(
    colors: [cream, darkCream],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [white, Color(0xFFFFFDF5)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      colorScheme: ColorScheme.fromSeed(
        seedColor: saffron,
        primary: saffron,
        secondary: gold,
        tertiary: deepMaroon,
        surface: cream,
        background: cream,
        onPrimary: white,
        onSecondary: deepMaroon,
        onSurface: deepMaroon,
        onBackground: deepMaroon,
      ),
      scaffoldBackgroundColor: cream,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.notoSerifDevanagari(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: deepMaroon,
        ),
        iconTheme: IconThemeData(color: deepMaroon),
        actionsIconTheme: IconThemeData(color: deepMaroon),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: saffron,
        unselectedItemColor: grey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 12),
      ),
      cardTheme: CardThemeData(
        color: white,
        elevation: 4,
        shadowColor: saffron.withOpacity(0.15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: saffron,
          foregroundColor: white,
          elevation: 4,
          shadowColor: saffron.withOpacity(0.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          textStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: saffron,
          side: const BorderSide(color: saffron, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          textStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: deepMaroon,
          textStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: saffron.withOpacity(0.3), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: saffron, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        labelStyle: GoogleFonts.poppins(color: darkGrey, fontSize: 16),
        hintStyle: GoogleFonts.poppins(color: grey, fontSize: 16),
        prefixIconColor: saffron,
        suffixIconColor: saffron,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.notoSerifDevanagari(fontSize: 36, fontWeight: FontWeight.w700, color: deepMaroon),
        displayMedium: GoogleFonts.notoSerifDevanagari(fontSize: 28, fontWeight: FontWeight.w700, color: deepMaroon),
        displaySmall: GoogleFonts.notoSerifDevanagari(fontSize: 24, fontWeight: FontWeight.w600, color: deepMaroon),
        headlineLarge: GoogleFonts.notoSerifDevanagari(fontSize: 22, fontWeight: FontWeight.w700, color: deepMaroon),
        headlineMedium: GoogleFonts.notoSerifDevanagari(fontSize: 20, fontWeight: FontWeight.w600, color: deepMaroon),
        headlineSmall: GoogleFonts.notoSerifDevanagari(fontSize: 18, fontWeight: FontWeight.w600, color: deepMaroon),
        titleLarge: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: deepMaroon),
        titleMedium: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: deepMaroon),
        titleSmall: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: deepMaroon),
        bodyLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: deepMaroon),
        bodyMedium: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: deepMaroon),
        bodySmall: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400, color: darkGrey),
        labelLarge: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: white),
        labelMedium: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500, color: white),
        labelSmall: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w400, color: grey),
      ),
      iconTheme: const IconThemeData(color: deepMaroon, size: 24),
      dividerTheme: DividerThemeData(
        color: saffron.withOpacity(0.2),
        thickness: 1,
        space: 20,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: saffron.withOpacity(0.1),
        selectedColor: saffron,
        disabledColor: grey.withOpacity(0.2),
        labelStyle: GoogleFonts.poppins(color: deepMaroon),
        secondaryLabelStyle: GoogleFonts.poppins(color: white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: GoogleFonts.notoSerifDevanagari(fontSize: 20, fontWeight: FontWeight.w700, color: deepMaroon),
        contentTextStyle: GoogleFonts.poppins(fontSize: 16, color: deepMaroon),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: deepMaroon,
        contentTextStyle: GoogleFonts.poppins(color: white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        behavior: SnackBarBehavior.floating,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: saffron,
        foregroundColor: white,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: saffron,
        linearTrackColor: Color(0xFFFFE0B2),
        circularTrackColor: Color(0xFFFFE0B2),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return saffron;
          return grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return saffron.withOpacity(0.4);
          return grey.withOpacity(0.3);
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return saffron;
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(white),
        side: BorderSide(color: saffron.withOpacity(0.5), width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return saffron;
          return grey;
        }),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: saffron,
        inactiveTrackColor: saffron.withOpacity(0.2),
        thumbColor: saffron,
        overlayColor: saffron.withOpacity(0.2),
        valueIndicatorColor: deepMaroon,
        valueIndicatorTextStyle: GoogleFonts.poppins(color: white),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: saffron,
        unselectedLabelColor: grey,
        indicatorColor: saffron,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
        unselectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 14),
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return lightTheme.copyWith(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: deepMaroon,
      colorScheme: lightTheme.colorScheme.copyWith(
        brightness: Brightness.dark,
        primary: lightSaffron,
        secondary: lightGold,
        surface: const Color(0xFF4A0F1B),
        background: deepMaroon,
        onSurface: cream,
        onBackground: cream,
      ),
      cardTheme: lightTheme.cardTheme.copyWith(
        color: const Color(0xFF4A0F1B),
        shadowColor: black.withOpacity(0.3),
      ),
      appBarTheme: lightTheme.appBarTheme.copyWith(
        titleTextStyle: GoogleFonts.notoSerifDevanagari(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: cream,
        ),
        iconTheme: const IconThemeData(color: cream),
        actionsIconTheme: const IconThemeData(color: cream),
      ),
      bottomNavigationBarTheme: lightTheme.bottomNavigationBarTheme.copyWith(
        backgroundColor: const Color(0xFF3D0A12),
        selectedItemColor: lightSaffron,
        unselectedItemColor: grey,
      ),
      inputDecorationTheme: lightTheme.inputDecorationTheme.copyWith(
        fillColor: const Color(0xFF4A0F1B),
        labelStyle: GoogleFonts.poppins(color: cream),
        hintStyle: GoogleFonts.poppins(color: grey),
      ),
      textTheme: lightTheme.textTheme.apply(bodyColor: cream, displayColor: cream),
      iconTheme: const IconThemeData(color: cream),
      dividerTheme: lightTheme.dividerTheme.copyWith(color: lightSaffron.withOpacity(0.2)),
      chipTheme: lightTheme.chipTheme.copyWith(
        backgroundColor: lightSaffron.withOpacity(0.15),
        selectedColor: lightSaffron,
        disabledColor: grey.withOpacity(0.3),
        labelStyle: GoogleFonts.poppins(color: cream),
        secondaryLabelStyle: GoogleFonts.poppins(color: deepMaroon),
      ),
      dialogTheme: lightTheme.dialogTheme.copyWith(
        backgroundColor: const Color(0xFF4A0F1B),
        titleTextStyle: GoogleFonts.notoSerifDevanagari(fontSize: 20, fontWeight: FontWeight.w700, color: cream),
        contentTextStyle: GoogleFonts.poppins(fontSize: 16, color: cream),
      ),
      snackBarTheme: lightTheme.snackBarTheme.copyWith(backgroundColor: lightSaffron),
      floatingActionButtonTheme: lightTheme.floatingActionButtonTheme.copyWith(
        backgroundColor: lightSaffron,
        foregroundColor: deepMaroon,
      ),
      progressIndicatorTheme: lightTheme.progressIndicatorTheme.copyWith(
        color: lightSaffron,
        linearTrackColor: lightSaffron.withOpacity(0.2),
        circularTrackColor: lightSaffron.withOpacity(0.2),
      ),
      switchTheme: lightTheme.switchTheme.copyWith(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return lightSaffron;
          return grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return lightSaffron.withOpacity(0.4);
          return grey.withOpacity(0.3);
        }),
      ),
    );
  }
}