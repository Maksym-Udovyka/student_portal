import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DataManager.loadTheme();

  runApp(StudentPortalApp());
}

class StudentPortalApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: DataManager.themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Student Portal',

          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.indigo,
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF5F5F5),
            appBarTheme: const AppBarTheme(
              centerTitle: true,
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
            cardTheme: const CardThemeData(
              color: Colors.white,
              elevation: 4,
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.indigo,
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF121212),
            appBarTheme: AppBarTheme(
              centerTitle: true,
              backgroundColor: Colors.indigo.shade900,
              foregroundColor: Colors.white,
            ),
            cardTheme: const CardThemeData(
              color: Color(0xFF1E1E1E),
              elevation: 4,
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            ),
          ),

          themeMode: currentMode,

          home: HomeScreen(),
        );
      },
    );
  }
}