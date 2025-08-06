import 'package:flutter/material.dart';
import 'package:food/models/json_to_model.dart';
import 'package:food/models/cart_model.dart';
import 'package:food/orderpage.dart';
import 'package:food/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class ComboDetailsScreen extends StatelessWidget {
  final Menu combo;
  final List<Foods> allFoods;

  const ComboDetailsScreen({
    super.key,
    required this.combo,
    required this.allFoods,
  });

  @override
  Widget build(BuildContext context) {
    final List<Foods> comboItems = allFoods
        .where((food) => combo.items.contains(food.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(combo.name),
        backgroundColor: Colors.deepOrange,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            final cartProvider = Provider.of<CartProvider>(context, listen: false);

            // Add each combo item to cart
            for (var item in comboItems) {
              cartProvider.addToCart(
                CartItem(
                  id: item.id.toString(),
                  name: item.name,
                  image: item.image,
                  price: item.price,
                ),
              );
            }

            // Navigate to OrderPage
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const OrderPage()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            minimumSize: const Size.fromHeight(50), // full width
          ),
          child: const Text(
            'Order Now',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(combo.images, height: 180, fit: BoxFit.cover),
            const SizedBox(height: 12),
            Text(combo.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            const Text("Items included:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...comboItems.map((item) => ListTile(
              leading: Image.asset(item.image, width: 40, height: 40),
              title: Text(item.name),
              subtitle: Text("₹${item.price.toStringAsFixed(2)}"),
            )),
          ],
        ),
      ),
    );
  }
}
