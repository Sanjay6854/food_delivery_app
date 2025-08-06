import 'package:flutter/material.dart';
import 'package:food/food_details_screen.dart';
import 'package:food/models/json_to_model.dart';


class CategoryFoodsScreen extends StatelessWidget {
  final int categoryId;
  final String categoryName;
  final List<Foods> allFoods;

  const CategoryFoodsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
    required this.allFoods,
  });

  @override
  Widget build(BuildContext context) {
    final List<Foods> filteredFoods = allFoods
        .where((food) => food.categoryId == categoryId)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: Colors.deepOrange,
      ),
      body: filteredFoods.isEmpty
          ? const Center(child: Text("No items found in this category"))
          : ListView.builder(
        itemCount: filteredFoods.length,
        itemBuilder: (_, index) {
          final food = filteredFoods[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Image.asset(
                food.image,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(food.name),
              subtitle: Text(food.description),
              trailing: Text('₹${food.price.toStringAsFixed(2)}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FoodDetailScreen(food: food),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
