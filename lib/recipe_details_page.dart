import 'package:flutter/material.dart';
import 'Autogen.dart';

class RecipeDetailPage extends StatelessWidget {
  final Recipes recipe;

  const RecipeDetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name ?? ""),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                recipe.image ?? "",
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

           
            const Text(
              "Ingredients",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

           
            ...?recipe.ingredients?.map(
              (ingredient) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text("• $ingredient"),
              ),
            ),

            const SizedBox(height: 25),

            
            const Text(
              "Instructions",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            
            ...?recipe.instructions?.asMap().entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  "${entry.key + 1}. ${entry.value}",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
