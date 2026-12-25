import 'package:flutter_test/flutter_test.dart';

import 'package:mis_lab02_236006/models/recipe.dart';

void main() {
  test('Recipe.fromJson skips empty ingredients', () {
    final recipe = Recipe.fromJson({
      'idMeal': '53072',
      'strMeal': 'Crispy Eggplant',
      'strInstructions': 'Slice eggplant.\r\n',
      'strYoutube': null,
      'strIngredient1': 'Egg Plants',
      'strMeasure1': '1 large',
      'strIngredient2': '',
      'strMeasure2': ' ',
      'strIngredient3': null,
    });

    expect(recipe.name, 'Crispy Eggplant');
    expect(recipe.instructions, 'Slice eggplant.');
    expect(recipe.youtube, '');
    expect(recipe.ingredients.length, 1);
    expect(recipe.ingredients.first.measure, '1 large');
  });
}
