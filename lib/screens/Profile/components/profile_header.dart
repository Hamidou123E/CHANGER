import 'package:flutter/material.dart';
import '../../../constants.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundImage:
              NetworkImage("https://i.postimg.cc/0jqKB6mS/Profile-Image.png"),
        ),
        const SizedBox(height: 10),
        Text(
          "Nom de l'Utilisateur",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
          ),
        ),
        Text(
          "email@exemple.com",
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
