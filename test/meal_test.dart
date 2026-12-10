import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  group('Meal.fromJson', () {
    test('correctly reads recipe information', () {
      final json = {
        'idMeal': '52772',
        'strMeal': 'Teriyaki Chicken',
        'strMealThumb': 'https://example.com/chicken.jpg',
        'strCategory': 'Chicken',
        'strArea': 'Japanese',
        'strInstructions': 'Cook the chicken.',
        'strIngredient1': 'Chicken',
        'strMeasure1': '500g',
        'strIngredient2': 'Soy Sauce',
        'strMeasure2': '2 tbsp',
        'strIngredient3': '',
        'strMeasure3': '',
      };

      final meal = Meal.fromJson(json);

      expect(meal.id, '52772');
      expect(meal.name, 'Teriyaki Chicken');
      expect(meal.image, 'https://example.com/chicken.jpg');
      expect(meal.category, 'Chicken');
      expect(meal.area, 'Japanese');
      expect(meal.instructions, 'Cook the chicken.');

      expect(meal.ingredients, ['500g Chicken', '2 tbsp Soy Sauce']);
    });

    test('handles missing recipe information', () {
      final meal = Meal.fromJson({});

      expect(meal.id, '');
      expect(meal.name, '');
      expect(meal.ingredients, isEmpty);
    });
  });
}
