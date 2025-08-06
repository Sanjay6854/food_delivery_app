import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        "title": "Order Confirmed",
        "subtitle": "Your order #1234 has been confirmed",
        "time": "2 mins ago"
      },
      {
        "title": "Promo Offer 🎉",
        "subtitle": "Get 20% off on your next order!",
        "time": "1 hour ago"
      },
      {
        "title": "New Restaurant Nearby",
        "subtitle": "Try out Spicy Bites just 500m away",
        "time": "Yesterday"
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return ListTile(
            leading: const Icon(Icons.notifications),
            title: Text(notification["title"]!),
            subtitle: Text(notification["subtitle"]!),
            trailing: Text(
              notification["time"]!,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}
