import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/app_icon.png'), // Optional logo
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                "Thala Foods",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Thala Foods is your trusted food delivery app offering a wide range of delicious dishes from top restaurants nearby. Our mission is to bring joy to your tastebuds while ensuring fast, safe, and hygienic delivery experiences.",
              style: TextStyle(fontSize: 16, height: 1.5,),
            ),
            const SizedBox(height: 20),
            const Text(
              "App Version",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Text("1.0.0"),
            const SizedBox(height: 20),
            const Text(
              "Our Mission",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Deliver happiness to every doorstep with fresh, quality food at your fingertips.",
            ),
            const SizedBox(height: 20),
            const Text(
              "Contact",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Text("Email: support@thalafoods.com"),
            const Text("Phone: +91 98765 43210"),
          ],
        ),
      ),
    );
  }
}
