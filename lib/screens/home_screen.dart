import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/meal_api.dart';
import 'meal_list_screen.dart';
import 'meal_detail_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealApi api = MealApi();

  late Future<List<Category>> categories;

  bool isLoadingRandom = false;

  @override
  void initState() {
    super.initState();
    categories = api.fetchCategories();
  }

  // Discover a random recipe
  Future<void> openRandomRecipe() async {
    setState(() {
      isLoadingRandom = true;
    });

    try {
      final meal = await api.fetchRandomMeal();

      if (!mounted) return;

      setState(() {
        isLoadingRandom = false;
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MealDetailScreen(mealId: meal.id),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoadingRandom = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not load a random recipe.')),
      );
    }
  }

  // Refresh categories
  Future<void> refreshCategories() async {
    final newCategories = api.fetchCategories();

    setState(() {
      categories = newCategories;
    });

    await newCategories;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Explorer'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'About Me',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // Random Recipe Button
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoadingRandom ? null : openRandomRecipe,
                icon: isLoadingRandom
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.shuffle),
                label: Text(
                  isLoadingRandom
                      ? 'Finding a recipe...'
                      : 'Discover a Random Recipe',
                ),
              ),
            ),
          ),

          // Categories
          Expanded(
            child: FutureBuilder<List<Category>>(
              future: categories,
              builder: (context, snapshot) {
                // Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                // Error
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Could not load categories.'),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              categories = api.fetchCategories();
                            });
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                final categoryList = snapshot.data ?? [];

                if (categoryList.isEmpty) {
                  return const Center(child: Text('No categories found.'));
                }

                // Pull to refresh and display categories
                return RefreshIndicator(
                  onRefresh: refreshCategories,
                  child: GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(12),
                    itemCount: categoryList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),

                    itemBuilder: (context, index) {
                      final category = categoryList[index];

                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MealListScreen(category: category.name),
                              ),
                            );
                          },

                          child: Column(
                            children: [
                              Expanded(
                                child: Image.network(
                                  category.image,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.restaurant,
                                      size: 50,
                                    );
                                  },
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Text(
                                  category.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
