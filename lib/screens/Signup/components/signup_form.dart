import 'package:flutter/material.dart';
import '../../../components/already_have_an_account_acheck.dart';
import 'package:projet_evenements/constants.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool _isObscure = true;
  bool _isConfirmObscure = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          children: [
            // Champ Prénom
            TextFormField(
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.next,
              cursorColor: kPrimaryColor,
              decoration: const InputDecoration(
                hintText: "Entrez votre prénom",
                labelText: "Prénom",
                prefixIcon: Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Icon(Icons.person),
                ),
              ),
            ),
            const SizedBox(height: defaultPadding),

            // Champ Nom
            TextFormField(
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.next,
              cursorColor: kPrimaryColor,
              decoration: const InputDecoration(
                hintText: "Entrez votre nom",
                labelText: "Nom",
                prefixIcon: Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Icon(Icons.person),
                ),
              ),
            ),
            const SizedBox(height: defaultPadding),

            // Champ Email
            TextFormField(
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              cursorColor: kPrimaryColor,
              decoration: const InputDecoration(
                hintText: "Votre email",
                labelText: "Email",
                prefixIcon: Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Icon(Icons.email),
                ),
              ),
            ),
            const SizedBox(height: defaultPadding),

            // Champ Mot de passe
            TextFormField(
              textInputAction: TextInputAction.next,
              obscureText: _isObscure,
              cursorColor: kPrimaryColor,
              decoration: InputDecoration(
                hintText: "Votre mot de passe",
                labelText: "Mot de passe",
                prefixIcon: const Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Icon(Icons.lock),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isObscure ? Icons.visibility : Icons.visibility_off,
                    color: kPrimaryColor,
                  ),
                  tooltip: _isObscure
                      ? "Afficher le mot de passe"
                      : "Masquer le mot de passe",
                  onPressed: () {
                    setState(() {
                      _isObscure = !_isObscure;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: defaultPadding),

            // Champ Confirmation du mot de passe
            TextFormField(
              textInputAction: TextInputAction.done,
              obscureText: _isConfirmObscure,
              cursorColor: kPrimaryColor,
              decoration: InputDecoration(
                hintText: "Confirmez votre mot de passe",
                labelText: "Confirmez le mot de passe",
                prefixIcon: const Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Icon(Icons.lock),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isConfirmObscure ? Icons.visibility : Icons.visibility_off,
                    color: kPrimaryColor,
                  ),
                  tooltip: _isConfirmObscure
                      ? "Afficher le mot de passe"
                      : "Masquer le mot de passe",
                  onPressed: () {
                    setState(() {
                      _isConfirmObscure = !_isConfirmObscure;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: defaultPadding * 2),

            // Bouton d'inscription
            ElevatedButton(
              onPressed: () {
                // Logique d'inscription ici...

                // Après une inscription réussie, rediriger vers MainScreen
                Navigator.pushReplacementNamed(context, '/home');
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                padding: const EdgeInsets.symmetric(vertical: defaultPadding),
              ),
              child: Text(
                "Inscrivez-Vous".toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: defaultPadding * 2),

            // Lien vers la page de connexion
            AlreadyHaveAnAccountCheck(
              login: false,
              press: () {
                Navigator.pushReplacementNamed(context, '/Login');
              },
            ),
          ],
        ),
      ),
    );
  }
}
