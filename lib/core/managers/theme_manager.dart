import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  // ========== Core Colors ==========
  primaryColor: const Color(0xFF2962FF), // Modern blue
  scaffoldBackgroundColor: const Color(0xFFF8F9FA), // Light gray background
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF2962FF),
    secondary: Color(0xFF00BFA5), // Teal accent
    surface: Colors.white,
    background: Color(0xFFF8F9FA),
    error: Color(0xFFB00020),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Color(0xFF212121),
    onBackground: Color(0xFF212121),
    onError: Colors.white,
  ),

  // ========== Text Styles ==========
  textTheme: GoogleFonts.poppinsTextTheme().copyWith(
    displayLarge: GoogleFonts.poppins(
      color: const Color(0xFF212121),
      fontSize: 40.0,
      fontWeight: FontWeight.bold,
    ),
    displayMedium: GoogleFonts.poppins(
      color: const Color(0xFF212121),
      fontSize: 32.0,
      fontWeight: FontWeight.bold,
    ),
    displaySmall: GoogleFonts.poppins(
      color: const Color(0xFF212121),
      fontSize: 28.0,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: GoogleFonts.poppins(
      color: const Color(0xFF212121),
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
    ),
    headlineSmall: GoogleFonts.poppins(
      color: const Color(0xFF212121),
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
    ),
    titleLarge: GoogleFonts.poppins(
      color: const Color(0xFF212121),
      fontSize: 18.0,
      fontWeight: FontWeight.bold,
    ),
    titleMedium: GoogleFonts.poppins(
      color: const Color(0xFF424242),
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: GoogleFonts.poppins(
      color: const Color(0xFF424242),
      fontSize: 16.0,
      fontWeight: FontWeight.normal,
    ),
    bodyMedium: GoogleFonts.poppins(
      color: const Color(0xFF424242),
      fontSize: 14.0,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: GoogleFonts.poppins(
      color: const Color(0xFF757575),
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
    ),
    labelLarge: GoogleFonts.poppins(
      color: const Color(0xFF2962FF),
      fontSize: 14.0,
      fontWeight: FontWeight.bold,
    ),
    labelMedium: GoogleFonts.poppins(
      color: const Color(0xFF2962FF),
      fontSize: 12.0,
      fontWeight: FontWeight.w600,
    ),
    labelSmall: GoogleFonts.poppins(
      color: const Color(0xFF757575),
      fontSize: 10.0,
      letterSpacing: 1.5,
      fontWeight: FontWeight.w800,
    ),
  ),

  // ========== Input Fields ==========
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey.shade50,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.grey.shade400),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.grey.shade400),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFF2962FF), width: 1.5),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    labelStyle: const TextStyle(color: Color(0xFF757575)),
    hintStyle: const TextStyle(color: Color(0xFF9E9E9E)),
    prefixIconColor: const Color(0xFF757575),
    suffixIconColor: const Color(0xFF757575),
  ),

  // ========== Buttons ==========
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF2962FF),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      elevation: 2,
      shadowColor: Colors.grey.withOpacity(0.5),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF2962FF),
      side: const BorderSide(color: Color(0xFF2962FF), width: 1.5),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: const Color(0xFF2962FF),
      textStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.underline,
      ),
    ),
  ),

  // ========== Icons ==========
  iconTheme: const IconThemeData(color: Color(0xFF424242)),
  primaryIconTheme: const IconThemeData(color: Color(0xFF424242)),

  // ========== Cards ==========
  cardTheme: CardTheme(
    color: Colors.white,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    shadowColor: Colors.grey.withOpacity(0.3),
    margin: const EdgeInsets.all(8),
  ),

  // ========== App Bar ==========
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: const Color(0xFF212121),
    elevation: 1,
    centerTitle: true,
    iconTheme: const IconThemeData(color: Color(0xFF212121)),
    titleTextStyle: GoogleFonts.poppins(
      color: const Color(0xFF212121),
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent,
    ),
  ),

  // ========== Other Properties ==========
  pageTransitionsTheme: const PageTransitionsTheme(builders: {
    TargetPlatform.android: ZoomPageTransitionsBuilder(),
    TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
  }),
  dividerTheme: DividerThemeData(
    color: Colors.grey.shade300,
    thickness: 1,
    space: 1,
  ),
  useMaterial3: true,
);
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  // ========== Core Colors ==========
  primaryColor: Colors.green,
  scaffoldBackgroundColor: Colors.black,
  colorScheme: const ColorScheme.dark(
    primary: Colors.green,
    secondary: Colors.greenAccent,
    surface: Color(0xFF121212),
    background: Colors.black,
    error: Color(0xFFCF6679),
    onPrimary: Colors.black,
    onSecondary: Colors.black,
    onSurface: Colors.white,
    onBackground: Colors.white,
    onError: Colors.black,
  ),

  // ========== Text Styles ==========
  textTheme: GoogleFonts.poppinsTextTheme().copyWith(
    displayLarge: GoogleFonts.poppins(
      color: Colors.white,
      fontSize: 40.0,
      fontWeight: FontWeight.bold,
    ),
    displayMedium: GoogleFonts.poppins(
      color: Colors.white,
      fontSize: 32.0,
      fontWeight: FontWeight.bold,
    ),
    displaySmall: GoogleFonts.poppins(
      color: Colors.white,
      fontSize: 28.0,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: GoogleFonts.poppins(
      color: Colors.green.shade200,
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
    ),
    headlineSmall: GoogleFonts.poppins(
      color: Colors.green.shade200,
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
    ),
    titleLarge: GoogleFonts.poppins(
      color: Colors.green.shade200,
      fontSize: 18.0,
      fontWeight: FontWeight.bold,
    ),
    titleMedium: GoogleFonts.poppins(
      color: Colors.green.shade300,
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: GoogleFonts.poppins(
      color: Colors.white,
      fontSize: 16.0,
      fontWeight: FontWeight.normal,
    ),
    bodyMedium: GoogleFonts.poppins(
      color: Colors.white,
      fontSize: 14.0,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: GoogleFonts.poppins(
      color: Colors.grey.shade400,
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
    ),
    labelLarge: GoogleFonts.poppins(
      color: Colors.green,
      fontSize: 14.0,
      fontWeight: FontWeight.bold,
    ),
    labelMedium: GoogleFonts.poppins(
      color: Colors.green,
      fontSize: 12.0,
      fontWeight: FontWeight.w600,
    ),
    labelSmall: GoogleFonts.poppins(
      color: Colors.grey.shade500,
      fontSize: 10.0,
      letterSpacing: 1.5,
      fontWeight: FontWeight.w800,
    ),
  ),

  // ========== Input Fields ==========
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey.shade900,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.grey.shade800),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.grey.shade800),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide:const BorderSide(color: Colors.green, width: 1.5),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    labelStyle: TextStyle(color: Colors.grey.shade400),
    hintStyle: TextStyle(color: Colors.grey.shade500),
    prefixIconColor: Colors.grey.shade400,
    suffixIconColor: Colors.grey.shade400,
  ),

  // ========== Buttons ==========
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      elevation: 4,
      shadowColor: Colors.green.withOpacity(0.3),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.green,
      side:const BorderSide(color: Colors.green, width: 1.5),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: Colors.green,
      textStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.underline,
      ),
    ),
  ),

  // ========== Icons ==========
  iconTheme: IconThemeData(color: Colors.green.shade300),
  primaryIconTheme: IconThemeData(color: Colors.green.shade300),

  // ========== Cards ==========
  cardTheme: CardTheme(
    color: const Color(0xFF1A1A1A),
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    shadowColor: Colors.green.withOpacity(0.2),
    margin: const EdgeInsets.all(8),
  ),

  // ========== App Bar ==========
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.black,
    foregroundColor: Colors.green,
    elevation: 1,
    centerTitle: true,
    iconTheme: const IconThemeData(color: Colors.green),
    titleTextStyle: GoogleFonts.poppins(
      color: Colors.green,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  ),

  // ========== Other Properties ==========
  pageTransitionsTheme: const PageTransitionsTheme(builders: {
    TargetPlatform.android: ZoomPageTransitionsBuilder(),
    TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
  }),
  dividerTheme: DividerThemeData(
    color: Colors.grey.shade800,
    thickness: 1,
    space: 1,
  ),
  useMaterial3: true,
);
