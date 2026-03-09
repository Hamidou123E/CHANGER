import 'package:flutter/material.dart';
import 'package:projet_evenements/components/already_have_an_account_acheck.dart';
import 'package:projet_evenements/constants.dart';
import 'package:projet_evenements/screens/Signup/signup_screen.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});
  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isVisible = false;
  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: "Email",
              hintText: "nom@exemple.com",
              prefixIcon: Padding(padding: EdgeInsets.all(defaultPadding), child: Icon(Icons.person)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: defaultPadding),
            child: TextFormField(
              obscureText: !_isVisible,
              decoration: InputDecoration(
                labelText: "Mot de passe",
                hintText: "Saisissez votre mot de passe",
                prefixIcon: const Padding(padding: EdgeInsets.all(defaultPadding), child: Icon(Icons.lock)),
                suffixIcon: IconButton(
                  icon: Icon(_isVisible ? Icons.visibility : Icons.visibility_off, color: kPrimaryColor),
                  onPressed: () => setState(() => _isVisible = !_isVisible),
                  tooltip: _isVisible ? "Masquer" : "Afficher",
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            child: Text("Login".toUpperCase()),
          ),
          const SizedBox(height: defaultPadding),
          AlreadyHaveAnAccountCheck(
            press: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen())),
          ),
        ],
      ),
    );
  }
}
