import 'package:flutter/material.dart';
import 'package:projet_evenements/components/already_have_an_account_acheck.dart';
import 'package:projet_evenements/constants.dart';
import 'package:projet_evenements/screens/Signup/signup_screen.dart';
// ignore: unused_import
import 'package:projet_evenements/screens/home_screen.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});
  @override
  State<LoginForm> createState() => _LF();
}

class _LF extends State<LoginForm> {
  bool _v = true;
  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          TextFormField(
            decoration: const InputDecoration(
              hintText: "Votre email",
              prefixIcon: Padding(
                padding: EdgeInsets.all(defaultPadding),
                child: Icon(Icons.email),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: defaultPadding),
            child: TextFormField(
              obscureText: _v,
              decoration: InputDecoration(
                hintText: "Votre mot de passe",
                prefixIcon: const Padding(
                  padding: EdgeInsets.all(defaultPadding),
                  child: Icon(Icons.lock),
                ),
                suffixIcon: IconButton(
                  icon: Icon(_v ? Icons.visibility : Icons.visibility_off),
                  onPressed: () => setState(() => _v = !_v),
                  tooltip: _v ? "Afficher" : "Masquer",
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
