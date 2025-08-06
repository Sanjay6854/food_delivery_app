import 'package:flutter/material.dart';
import 'package:food/food_details_screen.dart';
import '../models/json_to_model.dart';

class ViewAllFoodsScreen extends StatefulWidget {
  final List<Foods> foods;

  const ViewAllFoodsScreen({Key? key, required this.foods}) : super(key: key);

  @override
  State<ViewAllFoodsScreen> createState() => _ViewAllFoodsScreenState();
}

class _ViewAllFoodsScreenState extends State<ViewAllFoodsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Foods"),
        backgroundColor: Colors.deepOrange,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: widget.foods.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final food = widget.foods[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FoodDetailScreen(food: food),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        food.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  food.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '\u{20B9}${food.price.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.deepOrange),
                ),
              ],
            ),
          );
        }
        ,
      ),
    );
  }
}
