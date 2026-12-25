import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../services/meal_service.dart';
import '../widgets/error_message.dart';
import '../widgets/recipe_view.dart';

class RandomPage extends StatefulWidget {
  const RandomPage({super.key});

  @override
  State<RandomPage> createState() => _RandomPageState();
}

class _RandomPageState extends State<RandomPage> {
  final MealService _service = MealService();

  Recipe? _recipe;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadRecipe();
  }

  Future<void> _loadRecipe() async {
    try {
      final recipe = await _service.getRandomRecipe();
      if (!mounted) return;
      setState(() {
        _recipe = recipe;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: const Text('Рецепт на денот'),
      ),
      body: _hasError
          ? const ErrorMessage()
          : _recipe == null
          ? const Center(child: CircularProgressIndicator())
          : RecipeView(recipe: _recipe!),
    );
  }
}
