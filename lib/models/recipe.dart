class Recipe {
  final String id;
  final String name;
  final String img;
  final String instructions;
  final String youtube;
  final List<Ingredient> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.img,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  Recipe.fromJson(Map<String, dynamic> data)
    : id = data['idMeal'],
      name = data['strMeal'],
      img = data['strMealThumb'] ?? '',
      instructions = (data['strInstructions'] ?? '').trim(),
      youtube = (data['strYoutube'] ?? '').trim(),
      ingredients = _readIngredients(data);

  static List<Ingredient> _readIngredients(Map<String, dynamic> data) {
    final list = <Ingredient>[];
    for (var i = 1; i <= 20; i++) {
      final String name = (data['strIngredient$i'] ?? '').trim();
      final String measure = (data['strMeasure$i'] ?? '').trim();
      if (name.isNotEmpty) {
        list.add(Ingredient(name: name, measure: measure));
      }
    }
    return list;
  }
}

class Ingredient {
  final String name;
  final String measure;

  Ingredient({required this.name, required this.measure});
}
