

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:projet_evenements/screens/Login/login_screen.dart';
import 'package:projet_evenements/screens/profile_screen.dart';
import 'package:projet_evenements/screens/Signup/signup_screen.dart';
import 'package:projet_evenements/screens/calendar_screen.dart';
import 'package:projet_evenements/screens/event_form_screen.dart';
import 'package:projet_evenements/constants.dart';
import 'package:projet_evenements/screens/Welcome/welcome_screen.dart';
import 'package:projet_evenements/screens/main_screen.dart';
import 'package:projet_evenements/screens/microcontroller_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isDarkMode = await SharedPreferencesHelper.getDarkMode();
  runApp(MyApp(isDarkMode: isDarkMode));
}

class MyApp extends StatefulWidget {
  final bool isDarkMode;
  const MyApp({super.key, required this.isDarkMode});

  @override
  MyAppState createState() => MyAppState();

  // Nouvelle méthode pour accéder à l'état de MyApp
  static MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>();
}

class MyAppState extends State<MyApp> {
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  // Fonction pour changer le mode
  void changeTheme(ThemeMode themeMode) async {
    setState(() {
      _themeMode = themeMode;
    });
    await SharedPreferencesHelper.setDarkMode(themeMode == ThemeMode.dark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Application Événements',
      themeMode: _themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: Colors.white,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: Colors.black,
      ),
      initialRoute: '/Welcome',
      routes: {
        '/Welcome': (context) => WelcomeScreen(),
        '/Signup': (context) => SignUpScreen(),
        '/Login': (context) => LoginScreen(),
        '/eventForm': (context) => EventFormScreen(),
        '/calendar': (context) => CalendarScreen(),
        '/profile': (context) => ProfileScreen(),
        '/home': (context) => MainScreen(),
        '/micro-dashboard': (context) => const MicrocontrollerDashboard(),
      },
    );
  }
}

// Classe Helper pour gérer les préférences partagées
class SharedPreferencesHelper {
  static Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('darkMode') ?? false;
  }

  static Future<void> setDarkMode(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', isDarkMode);
  }
}
