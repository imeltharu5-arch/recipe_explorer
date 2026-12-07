import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Get all food categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List categories = data['categories'];

      return categories.map((json) => Category.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // Get meals by category
  Future<List<Meal>> fetchMeals(String category) async {
    final url = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeQueryComponent(category)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List meals = data['meals'] ?? [];

      return meals.map((json) {
        return Meal(
          id: json['idMeal'],
          name: json['strMeal'],
          image: json['strMealThumb'],
          category: category,
          area: '',
          instructions: '',
          ingredients: [],
        );
      }).toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // Search meals by name
  Future<List<Meal>> searchMeals(String name) async {
    final url = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeQueryComponent(name.trim())}',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final List meals = data['meals'] ?? [];

        return meals.map((json) => Meal.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search recipes');
      }
    } catch (error) {
      throw Exception('Search failed: $error');
    }
  }

  // Get full meal details
  Future<Meal> fetchMealDetails(String id) async {
    final url = Uri.parse('$baseUrl/lookup.php?i=$id');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final meals = data['meals'];

      if (meals == null || meals.isEmpty) {
        throw Exception('Meal not found');
      }

      return Meal.fromJson(meals[0]);
    } else {
      throw Exception('Failed to load meal details');
    }
  }

  // Get a random recipe
  Future<Meal> fetchRandomMeal() async {
    final url = Uri.parse('$baseUrl/random.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data['meals'];

      if (meals == null || meals.isEmpty) {
        throw Exception('No random recipe found');
      }

      return Meal.fromJson(meals[0]);
    } else {
      throw Exception('Failed to load random recipe');
    }
  }
}
