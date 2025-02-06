import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileMenuItem extends StatelessWidget {
  final String text;
  final String iconPath;
  final VoidCallback press;

  const ProfileMenuItem({
    super.key,
    required this.text,
    required this.iconPath,
    required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        margin: const EdgeInsets.symmetric(
            vertical: 5), // Ajoute un espacement entre les boutons
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30), // Arrondi les bords
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(66, 77, 77, 77),
              blurRadius: 8,
              spreadRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 45, // Augmente la taille des icônes
              height: 45,
              colorFilter: const ColorFilter.mode(
                Colors.black, // Change la couleur si nécessaire
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(
                width: 20), // Ajoute un espacement entre l’icône et le texte
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 18, // Augmente la taille du texte
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
