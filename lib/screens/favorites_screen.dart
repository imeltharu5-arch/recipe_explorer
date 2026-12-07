import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage storage = FavoritesStorage();

  late Future<List<Meal>> favorites;

  @override
  void initState() {
    super.initState();
    favorites = storage.getFavorites();
  }

  Future<void> refreshFavorites() async {
    setState(() {
      favorites = storage.getFavorites();
    });
  }

  Future<void> removeFavorite(String id) async {
    await storage.removeFavorite(id);
    await refreshFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites'), centerTitle: true),

      body: FutureBuilder<List<Meal>>(
        future: favorites,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Could not load favorites.'));
          }

          final mealList = snapshot.data ?? [];

          if (mealList.isEmpty) {
            return const Center(
              child: Text('You have no favorite recipes yet.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: mealList.length,

            itemBuilder: (context, index) {
              final meal = mealList[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),

                  leading: Image.network(
                    meal.image,
                    width: 65,
                    height: 65,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.restaurant, size: 45);
                    },
                  ),

                  title: Text(meal.name),
                  subtitle: Text(meal.category),

                  trailing: IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () {
                      removeFavorite(meal.id);
                    },
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealDetailScreen(mealId: meal.id),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
