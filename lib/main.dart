
import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/profile_page.dart';
import 'pages/data_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(NeoDashApp());
}

class AppState {
  static String userName = 'Irgi Leo';
  static String nim = '23670134';
  static String email = 'irgi@example.com';
  static String password = '1234'; // default for demo (admin / 1234)
  static List<Map<String, String>> dataList = [];
}

class NeoDashApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NeoDash Dark',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF0B0F14),
        colorScheme: ColorScheme.dark(primary: Color(0xFF1F7A8C)),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFF071322), elevation: 0),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => LoginPage(),
        '/dashboard': (_) => DashboardPage(),
        '/profile': (_) => ProfilePage(),
        '/data': (_) => DataPage(),
        '/settings': (_) => SettingsPage(),
      },
    );
  }
}
