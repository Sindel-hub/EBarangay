import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/appointment_provider.dart';
import 'providers/accessibility_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppointmentProvider()),
        ChangeNotifierProvider(create: (_) => AccessibilityProvider()),
      ],
      child: Consumer<AccessibilityProvider>(
        builder: (context, accessibility, _) {
          return MaterialApp(
            title: 'eBarangay',
            debugShowCheckedModeBanner: false,
            theme: _buildTheme(accessibility.highContrast, accessibility.fontSize),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }

  ThemeData _buildTheme(bool highContrast, double fontSize) {
    final colorScheme = highContrast
        ? ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
            primary: Colors.black,
            secondary: Colors.yellow,
            surface: Colors.white,
          )
        : ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: TextTheme(
        displayLarge: TextStyle(fontSize: fontSize + 24),
        displayMedium: TextStyle(fontSize: fontSize + 20),
        displaySmall: TextStyle(fontSize: fontSize + 16),
        headlineLarge: TextStyle(fontSize: fontSize + 14),
        headlineMedium: TextStyle(fontSize: fontSize + 12),
        headlineSmall: TextStyle(fontSize: fontSize + 10),
        titleLarge: TextStyle(fontSize: fontSize + 6),
        titleMedium: TextStyle(fontSize: fontSize + 4),
        titleSmall: TextStyle(fontSize: fontSize + 2),
        bodyLarge: TextStyle(fontSize: fontSize + 2),
        bodyMedium: TextStyle(fontSize: fontSize),
        bodySmall: TextStyle(fontSize: fontSize - 2),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 56),
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: TextStyle(fontSize: fontSize + 2, fontWeight: FontWeight.bold),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
