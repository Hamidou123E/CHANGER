import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  // Variable d'état pour gérer le mode sombre
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light, // Changement dynamique du mode
      darkTheme: ThemeData.dark(), // Thème sombre
      theme: ThemeData.light(), // Thème clair
      home: SettingsScreen(
        isDarkMode: isDarkMode,
        onThemeChanged: (bool value) {
          setState(() {
            isDarkMode = value; // Mettre à jour le mode sombre
          });
        },
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const SettingsScreen(
      {super.key, required this.isDarkMode, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Paramètres'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          // Notification Settings
          SwitchListTile(
            title: Text('Activer les notifications'),
            value: true, // Remplacer par une variable d'état si nécessaire
            onChanged: (bool value) {
              // Ajouter la logique pour activer/désactiver les notifications
            },
          ),

          // Dark/Light Mode Toggle
          SwitchListTile(
            title: Text('Mode sombre'),
            value: isDarkMode,
            onChanged:
                onThemeChanged, // Passer la fonction pour mettre à jour le mode
          ),

          // Synchronization with Supabase
          ListTile(
            title: Text('Synchroniser avec Supabase'),
            subtitle:
                Text('Connectez votre compte pour sauvegarder vos événements.'),
            trailing: Icon(Icons.cloud_sync),
            onTap: () {
              // Ajouter la logique pour configurer la synchronisation avec Supabase
            },
          ),
        ],
      ),
    );
  }
}
