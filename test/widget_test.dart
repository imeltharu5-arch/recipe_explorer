import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/main.dart';

void main() {
  testWidgets('Recipe Explorer displays the home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RecipeExplorerApp());

    expect(find.text('Recipe Explorer'), findsOneWidget);
    expect(find.text('Discover a Random Recipe'), findsOneWidget);
  });
}
