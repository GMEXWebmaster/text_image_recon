import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:text_image_recon/config/theme_config.dart';
import 'package:text_image_recon/localization/app_localizations.dart';
import 'package:text_image_recon/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Text Image Recon',
      debugShowCheckedModeBanner: false,
      
      // Tema global
      theme: ThemeConfig.lightTheme,
      darkTheme: ThemeConfig.darkTheme,
      themeMode: ThemeMode.system,
      
      // Internacionalización
      supportedLocales: const [
        Locale('es', 'MX'), // Español México
        Locale('en', 'US'), // Inglés USA
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      
      home: const HomeScreen(),
    );
  }
}

