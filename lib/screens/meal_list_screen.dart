import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';

class MealListScreen extends StatefulWidget {
  final String category;

  const MealListScreen({super.key, required this.category});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi api = MealApi();

  late Future<List<Meal>> meals;

  @override
  void initState() {
    super.initState();
    meals = api.fetchMeals(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),

      body: FutureBuilder<List<Meal>>(
        future: meals,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Could not load recipes.'),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        meals = api.fetchMeals(widget.category);
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final mealList = snapshot.data ?? [];

          if (mealList.isEmpty) {
            return const Center(child: Text('No recipes found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: mealList.length,

            itemBuilder: (context, index) {
              final meal = mealList[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Image.network(
                    meal.image,
                    width: 65,
                    height: 65,
                    fit: BoxFit.cover,
                  ),
                  title: Text(meal.name),
                  subtitle: Text(widget.category),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
