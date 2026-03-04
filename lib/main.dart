// ===========================================
// IMPORT: Bring in Flutter's Material Design widgets
// ===========================================
import 'package:flutter/material.dart';

// Import our View (the home screen)
import 'views/home_page.dart';

// ===========================================
// MAIN FUNCTION - Entry point of the app
// ===========================================
void main() {
  runApp(const MyApp());
}

// ===========================================
// MYAPP - Root widget, sets up theme (LO 8)
// ===========================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Info App',
      // LO 8: Global Theme
      theme: ThemeData(
        primarySwatch: Colors.green,
        // APP BAR THEME - styles all app bars
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
        // BUTTON THEME - styles all elevated buttons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
            minimumSize: const Size(100, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        // TEXT THEME - styles all text
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ),
      // home points to our View
      home: const HomePage(),
    );
  }
}
