import 'package:flutter/material.dart';
import 'package:food/signin.dart';
import 'package:food/signup.dart';
import 'package:food/utils/asset_constants.dart';
import 'package:food/utils/string_constants.dart';
import 'package:food/widgets/custom_widgets.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      Center(
                        child: Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Image.asset(
                            AssetConstants.burgerImage,
                            width: 120,
                            height: 120,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),

                      buildSignInButton(
                        text: signInText,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignInPage()),
                          );
                        },
                      ),
                      const SizedBox(height: 20),

                      buildSignInButton(
                        text: signUpText,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignUpScreen()),
                          );
                        },
                      ),

                      Spacer(),

                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: buildPositioned(context),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

