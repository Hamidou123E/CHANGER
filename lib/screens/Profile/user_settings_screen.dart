import 'package:flutter/material.dart';
import '../../constants.dart';

class UserSettingsScreen extends StatefulWidget {
  const UserSettingsScreen({super.key});

  @override
  UserSettingsScreenState createState() => UserSettingsScreenState();
}

class UserSettingsScreenState extends State<UserSettingsScreen> {
  bool isNotificationsEnabled = true; // État des notifications

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Paramètres",
          style: TextStyle(color: kPrimaryColor),
        ),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: kPrimaryColor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              title: const Text("Changer le mot de passe"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Ajouter une logique pour changer le mot de passe
              },
            ),
            const Divider(),

            // Toggle des notifications
            SwitchListTile(
              title: const Text("Activer les notifications"),
              value: isNotificationsEnabled,
              onChanged: (bool value) {
                setState(() {
                  isNotificationsEnabled = value;
                });
              },
            ),
            const Divider(),

            ListTile(
              title: const Text("Déconnexion"),
              trailing: const Icon(Icons.exit_to_app),
              onTap: () {
                // Ajouter une logique de déconnexion
              },
            ),
          ],
        ),
      ),
    );
  }
}
