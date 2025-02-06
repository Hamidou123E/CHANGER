import 'package:flutter/material.dart';
import 'package:projet_evenements/screens/Profile/components/profile_menu_list.dart'; // Import pour la liste des menus
import '../constants.dart'; // Import pour la couleur primaire
import 'Profile/components/profile_header.dart'; // Import pour le header du profil

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Profil", style: TextStyle(color: kPrimaryColor)),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: kPrimaryColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: const [
            ProfileHeader(), // Affichage de l'avatar et du nom de l'utilisateur
            SizedBox(height: 20),
            ProfileMenuList(), // Liste des options du profil
          ],
        ),
      ),
    );
  }
}
