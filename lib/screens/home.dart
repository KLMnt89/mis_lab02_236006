import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';
import '../widgets/error_message.dart';
import '../widgets/search_field.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final MealService _service = MealService();

  List<Category> _categories = [];
  String _query = '';
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final categories = await _service.getCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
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

  Widget _buildList() {
    final filtered = _categories
        .where((c) => c.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    if (filtered.isEmpty) {
      return const Center(child: Text('Нема пронајдени категории'));
    }
    return ListView.builder(
      itemCount: filtered.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return CategoryCard(category: filtered[index]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            tooltip: 'Рандом рецепт на денот',
            onPressed: () {
              Navigator.pushNamed(context, "/random");
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
          ? const ErrorMessage()
          : Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  SearchField(
                    hint: 'Пребарај категорија',
                    onChanged: (value) {
                      setState(() {
                        _query = value.trim();
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Expanded(child: _buildList()),
                ],
              ),
            ),
    );
  }
}
