import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi api = MealApi();
  final FavoritesStorage storage = FavoritesStorage();

  late Future<Meal> mealDetails;

  bool isFavorite = false;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    mealDetails = api.fetchMealDetails(widget.mealId);
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    final favorites = await storage.getFavorites();

    if (!mounted) return;

    setState(() {
      isFavorite = favorites.any((meal) => meal.id == widget.mealId);
    });
  }

  Future<void> toggleFavorite(Meal meal) async {
    setState(() {
      isSaving = true;
    });

    if (isFavorite) {
      await storage.removeFavorite(meal.id);
    } else {
      await storage.saveFavorite(meal);
    }

    if (!mounted) return;

    setState(() {
      isFavorite = !isFavorite;
      isSaving = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite ? 'Added to favorites!' : 'Removed from favorites!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe Details')),

      body: FutureBuilder<Meal>(
        future: mealDetails,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Could not load recipe details.'),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        mealDetails = api.fetchMealDetails(widget.mealId);
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final meal = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    meal.image,
                    width: double.infinity,
                    height: 230,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 230,
                        child: Center(child: Icon(Icons.restaurant, size: 60)),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  meal.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text('Category: ${meal.category}'),
                Text('Area: ${meal.area}'),

                const SizedBox(height: 12),

                // Favorite button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isSaving ? null : () => toggleFavorite(meal),
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                    ),
                    label: Text(
                      isFavorite ? 'Remove from Favorites' : 'Add to Favorites',
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Ingredients',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                ...meal.ingredients.map(
                  (ingredient) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text('• $ingredient'),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Instructions',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Text(
                  meal.instructions.isEmpty
                      ? 'No instructions available.'
                      : meal.instructions,
                  style: const TextStyle(fontSize: 15),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
