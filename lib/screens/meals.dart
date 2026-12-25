import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/error_message.dart';
import '../widgets/meal_grid.dart';
import '../widgets/search_field.dart';

class MealsPage extends StatefulWidget {
  const MealsPage({super.key});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  final MealService _service = MealService();

  Category? _category;
  List<Meal> _meals = [];
  List<Meal> _visibleMeals = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_category == null) {
      _category = ModalRoute.of(context)!.settings.arguments as Category;
      _loadMeals();
    }
  }

  Future<void> _loadMeals() async {
    try {
      final meals = await _service.getMealsByCategory(_category!.name);
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _visibleMeals = meals;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _search(String value) async {
    final query = value.trim();
    if (query.isEmpty) {
      setState(() {
        _visibleMeals = _meals;
      });
      return;
    }
    try {
      final results = await _service.searchMeals(query, _category!.name);
      if (!mounted) return;
      setState(() {
        _visibleMeals = results;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Пребарувањето не успеа')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: Text(_category!.name),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
          ? const ErrorMessage()
          : Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  SearchField(hint: 'Пребарај јадење', onSubmitted: _search),
                  const SizedBox(height: 8),
                  Expanded(
                    child: _visibleMeals.isEmpty
                        ? const Center(child: Text('Нема пронајдени јадења'))
                        : MealGrid(meals: _visibleMeals),
                  ),
                ],
              ),
            ),
    );
  }
}
