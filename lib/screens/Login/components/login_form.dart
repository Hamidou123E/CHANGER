import 'package:flutter/material.dart';
import 'package:projet_evenements/components/already_have_an_account_acheck.dart';
import 'package:projet_evenements/constants.dart';
import 'package:projet_evenements/screens/Signup/signup_screen.dart';
// ignore: unused_import
import 'package:projet_evenements/screens/home_screen.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            cursorColor: kPrimaryColor,
            onSaved: (email) {},
            decoration: const InputDecoration(
              labelText: "Email",
              hintText: "Votre email",
              prefixIcon: Padding(
                padding: EdgeInsets.all(defaultPadding),
                child: Icon(Icons.person, semanticLabel: 'Icône utilisateur'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: defaultPadding),
            child: TextFormField(
              textInputAction: TextInputAction.done,
              obscureText: _isObscure,
              cursorColor: kPrimaryColor,
              decoration: InputDecoration(
                labelText: "Mot de passe",
                hintText: "Votre mot de passe",
                prefixIcon: const Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Icon(Icons.lock, semanticLabel: 'Icône cadenas'),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isObscure ? Icons.visibility : Icons.visibility_off,
                    color: kPrimaryColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObscure = !_isObscure;
                    });
                  },
                  tooltip: _isObscure
                      ? 'Afficher le mot de passe'
                      : 'Masquer le mot de passe',
                ),
              ),
            ),
          ),
          const SizedBox(height: defaultPadding),
          // ElevatedButton(

          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) {
          //           return const HomeScreen();
          //         },
          //       ),
          //     );
          //   },
          //   child: Text(
          //     "Login".toUpperCase(),
          //   ),
          // ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                  context, '/home'); // Rediriger vers MainScreen
            },
            child: Text(
              "Login".toUpperCase(),
            ),
          ),

          const SizedBox(height: defaultPadding),
          AlreadyHaveAnAccountCheck(
            press: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const SignUpScreen();
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
