import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../models/recipe.dart';
import '../services/meal_service.dart';
import '../widgets/error_message.dart';
import '../widgets/recipe_view.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  final MealService _service = MealService();

  Meal? _meal;
  Recipe? _recipe;
  bool _hasError = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_meal == null) {
      _meal = ModalRoute.of(context)!.settings.arguments as Meal;
      _loadRecipe();
    }
  }

  Future<void> _loadRecipe() async {
    try {
      final recipe = await _service.getRecipe(_meal!.id);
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
        title: Text(_meal!.name),
      ),
      body: _hasError
          ? const ErrorMessage()
          : _recipe == null
          ? const Center(child: CircularProgressIndicator())
          : RecipeView(recipe: _recipe!),
    );
  }
}
