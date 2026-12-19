import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/core/theme/theme_controller.dart';
import 'package:zalo_redesign/core/theme/zalo_theme.dart';

void main() {
  runApp(const ZaloRedesignApp());
}

class ZaloRedesignApp extends StatelessWidget {
  const ZaloRedesignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: zaloThemeMode,
      builder: (context, mode, _) {
        return MaterialApp(
          title: 'Zalo Redesign — 50 Screens Flutter',
          debugShowCheckedModeBanner: false,
          theme: ZaloTheme.light,
          darkTheme: ZaloTheme.dark,
          themeMode: mode,
          initialRoute: AppRoutes.onboarding,
          routes: AppRoutes.builders,
        );
      },
    );
  }
}
