import 'package:flutter/material.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Us"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.contact_mail, size: 60, color: Colors.deepPurple),
            const SizedBox(height: 20),
            const Text(
              "We’d love to hear from you!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "If you have any questions, feedback, or need support, feel free to reach out to us anytime.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 30),

            // Email
            ListTile(
              leading: const Icon(Icons.email, color: Colors.teal),
              title: const Text("Email"),
              subtitle: const Text("support@thalafoods.com"),
              onTap: () {
                // Handle email launch (can be added later)
              },
            ),

            // Phone
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text("Phone"),
              subtitle: const Text("+91 98765 43210"),
              onTap: () {
                // Handle phone dial (can be added later)
              },
            ),

            // Address (optional)
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.redAccent),
              title: const Text("Address"),
              subtitle: const Text("123, Food Street, Chennai, Tamil Nadu"),
            ),
          ],
        ),
      ),
    );
  }
}
