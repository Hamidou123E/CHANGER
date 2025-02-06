// import 'package:flutter/material.dart';
// import 'profile_menu_item.dart';
// import '../edit_profile_screen.dart';
// import '../user_settings_screen.dart';

// class ProfileMenuList extends StatelessWidget {
//   const ProfileMenuList({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         ProfileMenuItem(
//           text: "Mon Compte",
//           iconPath: "assets/icons/User Icon.svg",
//           press: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => EditProfileScreen()),
//             );
//           },
//         ),
//         ProfileMenuItem(
//           text: "Paramètres",
//           iconPath: "assets/icons/Settings.svg",
//           press: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => UserSettingsScreen()),
//             );
//           },
//         ),
//         ProfileMenuItem(
//           text: "Centre d'Aide",
//           iconPath: "assets/icons/Question mark.svg",
//           press: () {},
//         ),
//         ProfileMenuItem(
//           text: "Déconnexion",
//           iconPath: "assets/icons/Log out.svg",
//           press: () {},
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'profile_menu_item.dart';
import '../edit_profile_screen.dart';
import '../user_settings_screen.dart';

class ProfileMenuList extends StatelessWidget {
  const ProfileMenuList({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centre verticalement
          crossAxisAlignment:
              CrossAxisAlignment.center, // Centre horizontalement
          children: [
            ProfileMenuItem(
              text: "Mon Compte",
              iconPath: "assets/icons/User Icon.svg",
              press: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => EditProfileScreen()),
                );
              },
            ),
            const SizedBox(
                height: 20), // Ajoute un espacement entre les éléments
            ProfileMenuItem(
              text: "Paramètres",
              iconPath: "assets/icons/Settings.svg",
              press: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserSettingsScreen()),
                );
              },
            ),
            const SizedBox(height: 20),
            ProfileMenuItem(
              text: "Centre d'Aide",
              iconPath: "assets/icons/Question mark.svg",
              press: () {},
            ),
            const SizedBox(height: 20),
            ProfileMenuItem(
              text: "Déconnexion",
              iconPath: "assets/icons/Log out.svg",
              press: () {},
            ),
          ],
        ),
      ),
    );
  }
}
