import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';

class ZaloTheme {
  ZaloTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ZaloColors.primary,
          primary: ZaloColors.primary,
          secondary: ZaloColors.skyAccent,
          surface: ZaloColors.white,
          error: ZaloColors.danger,
        ),
        scaffoldBackgroundColor: ZaloColors.bgCanvas,
        appBarTheme: const AppBarTheme(
          backgroundColor: ZaloColors.primary,
          foregroundColor: ZaloColors.white,
          elevation: 0,
          centerTitle: false,
        ),
        dividerColor: ZaloColors.border,
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ZaloColors.primary,
          brightness: Brightness.dark,
          primary: ZaloColors.skyAccent,
          surface: ZaloColors.darkSurface,
          error: ZaloColors.danger,
        ),
        scaffoldBackgroundColor: ZaloColors.darkBg,
        appBarTheme: const AppBarTheme(
          backgroundColor: ZaloColors.darkSurface,
          foregroundColor: ZaloColors.white,
          elevation: 0,
          centerTitle: false,
        ),
        dividerColor: ZaloColors.darkBorder,
      );
}
