import 'package:flutter/material.dart';
import 'package:food/payment_page.dart';
import 'package:food/providers/cart_provider.dart';
import 'package:food/utils/color_constants.dart';
import 'package:food/widgets/custom_widgets.dart';
import 'package:provider/provider.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Order'),
        backgroundColor: AppColors.primary,
      ),
      bottomNavigationBar: buildBottomNavigationBar(context, 1,amount: cart.totalPrice),
      body: cart.items.isEmpty
          ? const Center(child: Text("No Orders"))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return ListTile(
                  leading: Image.asset(item.image, width: 50),
                  title: Text(item.name),
                  subtitle: Text('₹${item.price} '),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () =>
                            cart.decreaseQuantity(item.id),
                      ),
                      Text('${item.quantity}',style: TextStyle(fontSize: 18),),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () =>
                            cart.increaseQuantity(item.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () =>
                            cart.removeFromCart(item.id),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentMethodScreen(amount: cart.totalPrice),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                minimumSize: const Size.fromHeight(50), // full width
              ),
              child: Text(
                  'Proceed to Payment (₹${cart.totalPrice.toStringAsFixed(2)})',style: TextStyle(color: Colors.white),),
            ),
          ),
        ],
      ),
    );
  }
}
