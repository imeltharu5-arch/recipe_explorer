import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  // Save a meal to favorites
  Future<void> saveFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favorites = prefs.getStringList('favorites') ?? [];

    favorites.removeWhere((item) {
      return jsonDecode(item)['idMeal'] == meal.id;
    });

    favorites.add(
      jsonEncode({
        'idMeal': meal.id,
        'strMeal': meal.name,
        'strMealThumb': meal.image,
        'strCategory': meal.category,
        'strArea': meal.area,
        'strInstructions': meal.instructions,
        'ingredients': meal.ingredients,
      }),
    );

    await prefs.setStringList('favorites', favorites);
  }

  // Get all saved favorites
  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favorites = prefs.getStringList('favorites') ?? [];

    return favorites.map((item) {
      final data = jsonDecode(item);

      return Meal(
        id: data['idMeal'],
        name: data['strMeal'],
        image: data['strMealThumb'],
        category: data['strCategory'],
        area: data['strArea'],
        instructions: data['strInstructions'],
        ingredients: List<String>.from(data['ingredients']),
      );
    }).toList();
  }

  // Remove a favorite
  Future<void> removeFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favorites = prefs.getStringList('favorites') ?? [];

    favorites.removeWhere((item) {
      return jsonDecode(item)['idMeal'] == id;
    });

    await prefs.setStringList('favorites', favorites);
  }
}
