import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food/utils/string_constants.dart';
import 'package:food/widgets/custom_widgets.dart';
import 'package:food/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();

}

class _SignInPageState extends State<SignInPage> {
  bool _isObscure=true;
  final TextEditingController emailController = TextEditingController(text: "abcd251203@gmail.com");
  final TextEditingController passwordController = TextEditingController(text: "123456");

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _signIn() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // ✅ Save login flag
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Sign-in failed')),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            backButton(context),
            SizedBox(height: 150),
            buildSignInText(text: signInText),
            SizedBox(height: 30),
            buildTextField(text: emailAddressText, controller: emailController),
            SizedBox(height: 20),
            buildTextField(
            text: 'Password',
            controller: passwordController,
            isPassword: true,
            obscure: _isObscure,
            onToggleVisiblity: () {
              setState(() {
                _isObscure = !_isObscure;
              });
            },
            ),
            SizedBox(height: 30),
            buildSignInButton(
              text: signInText,
              onTap: _signIn,
            ),
            buildForgetPasswordText(),
            Spacer(),
            buildPositioned(context),
          ],
        ),
      ),
    );
  }
}
