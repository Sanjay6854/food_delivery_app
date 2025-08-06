import 'package:flutter/material.dart';
import 'package:food/models/cart_model.dart';
import 'package:food/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import '../models/json_to_model.dart';
import 'orderpage.dart';

class FoodDetailScreen extends StatelessWidget {
  final Foods food;

  const FoodDetailScreen({Key? key, required this.food}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(food.name),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                food.image,
                height: 200,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              food.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '\u{20B9}${food.price.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18, color: Colors.deepOrange),
            ),
            const SizedBox(height: 16),
            const Text(
              'description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              food.description ?? 'No description available.',
              style: const TextStyle(fontSize: 15),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final cartProvider = Provider.of<CartProvider>(context, listen: false);
                  cartProvider.addToCart(
                    CartItem(
                      id: food.id.toString(),
                      name: food.name,
                      image: food.image,
                      price: food.price,
                    ),
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OrderPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),

                child: const Text(
                  "Order Now",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
