import 'package:flutter/material.dart';

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  @override
  Widget build(BuildContext context) {

    
    final data = {
      "recipes": [
        {
          "id": 1,
          "name": "Classic Margherita Pizza",
          "difficulty": "Easy",
          "ingredients": [
            "Pizza dough",
            "Tomato sauce",
            "Fresh mozzarella cheese",
            "Fresh basil leaves",
            "Olive oil",
            "Salt and pepper to taste"
          ],
          "instructions": [
            "Preheat the oven to 475 F (245 C).",
            "Roll out the pizza dough and spread tomato sauce evenly.",
            "Top with slices of mozzarella and basil leaves.",
            "Drizzle olive oil and season with salt and pepper.",
            "Bake for 12-15 minutes until crust is golden brown.",
            "Slice and serve hot."
          ]
        }
      ]
    };

    List recipes = data["recipes"] as List;

    return Scaffold(
      appBar: AppBar(title: const Text("Recipes")),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {

          List ingredients = recipes[index]["ingredients"];
          List steps = recipes[index]["instructions"];

          return Card(
            margin: const EdgeInsets.all(12),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  
                  Text(
                    recipes[index]["name"],
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 6),

                  /// Difficulty
                  Text(
                    "Difficulty: ${recipes[index]["difficulty"]}",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 12),

                 
                  const Text("Ingredients",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  ...ingredients.map((item) => Text("• $item")),

                  const SizedBox(height: 12),

                 
                  const Text("Instructions",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  ...List.generate(
                    steps.length,
                    (i) => Text("${i + 1}. ${steps[i]}"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
