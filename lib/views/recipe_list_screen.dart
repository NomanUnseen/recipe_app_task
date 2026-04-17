import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../services/recipe_repository.dart';
import 'widgets/recipe_card.dart'; // Widget-imported

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  final RecipeRepository _repository = RecipeRepository();
  late Future<List<Recipe>> _recipeFuture;

  @override
  void initState() {
    super.initState();
    _recipeFuture = _repository.fetchRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recipe Explorer"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: FutureBuilder<List<Recipe>>(
        future: _recipeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Having trouble parsing the data!"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No recipes found."));
          }

          final recipes = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            itemCount: recipes.length,
            itemBuilder: (context, index) {

              return RecipeCard(recipe: recipes[index]);
            },
          );
        },
      ),
    );
  }
}