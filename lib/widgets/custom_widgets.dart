import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:food/homescreen.dart';
import 'package:food/models/json_to_model.dart';
import 'package:food/orderpage.dart';
import 'package:food/payment_page.dart';
import 'package:food/profile_screen.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';


Widget buildPositioned(BuildContext context) {
  final authProvider = Provider.of<AuthProvider>(context);
  final user = authProvider.user;

  return Column(
    children: [
      Row(
        children: [
          Expanded(child: Divider(thickness: 1, color: Colors.grey)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Or connect with',
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset("assets/images/burger1.jpg", height: 100, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage("assets/images/facebook.png"),
                  backgroundColor: Colors.transparent,
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () async {
                    print("Google signin");
                    EasyLoading.show(status: 'loading...');
                    await authProvider.signInWithGoogle();
                    EasyLoading.dismiss();
                    if (user != null) {
                      print("User ${user!.email}");
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => HomeScreen()));
                    }
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage("assets/images/google.png"),
                    backgroundColor: Colors.transparent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}


IconButton buildIconButton(BuildContext context) {
  return IconButton(
    icon: Icon(Icons.arrow_back),
    onPressed: () {
      Navigator.pop(context);
    },
  );
}

Padding buildSignInText({ String? text,}) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 30),
    child: Text(
      text!,
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

Widget buildTextField({
  required String text,
  required TextEditingController controller,
  bool isPassword = false,
  bool obscure = false,
  Widget? suffixIcon,
  VoidCallback? onToggleVisiblity,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 30),
    child: TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: text,
        filled: true,
        fillColor: Colors.grey[200],
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: onToggleVisiblity,
        )
            : suffixIcon,
      ),
    ),
  );
}

Padding buildSignInButton({String? text, VoidCallback? onTap}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 30),
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepOrange,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Text(
        text!,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Padding buildForgetPasswordText() {
  return Padding(
    padding: EdgeInsets.only(top: 10, right: 30),
    child: Align(
      alignment: Alignment.centerRight,
      child: Text(
        "Forgot Password?",
        style: TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}

BottomNavigationBar buildBottomNavigationBar(
    BuildContext context,
    int currentIndex, {
      Foods? food,
      double amount = 0
    }) {
  return BottomNavigationBar(
    selectedItemColor: Colors.deepOrange,
    unselectedItemColor: Colors.grey,
    showUnselectedLabels: true,
    currentIndex: currentIndex,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(icon: Icon(Icons.receipt), label: "Order"),
      BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Payment"),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    ],
    onTap: (index) {
      if (index == currentIndex) return;
      switch (index) {
        case 0:
          Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
          break;
        case 1:
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => OrderPage()),
          );
          break;
        case 2:
          Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMethodScreen(amount: amount)));
          break;
        case 3:
          Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen()));
          break;
      }
    },
  );
}

IconButton backButton(BuildContext context) {
  return IconButton(
      onPressed:(){Navigator.push(context,MaterialPageRoute(builder: (context) => HomeScreen()));},
      icon: Icon(Icons.arrow_back) );
}