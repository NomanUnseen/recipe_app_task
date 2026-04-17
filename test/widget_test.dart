import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:module23_live_quiz/views/recipe_list_screen.dart'; // Nijer project name dao

void main() {
  testWidgets('Recipe list screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: RecipeListScreen(),
      ),
    );


    expect(find.byType(CircularProgressIndicator), findsOneWidget);


    await tester.pumpAndSettle();


    expect(find.byType(CircularProgressIndicator), findsNothing);

    expect(find.text('Pasta Carbonara'), findsOneWidget);

    expect(find.byType(ListView), findsOneWidget);
  });
}
