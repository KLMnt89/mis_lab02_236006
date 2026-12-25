import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';
import 'ingredients_list.dart';

class RecipeView extends StatelessWidget {
  const RecipeView({super.key, required this.recipe});

  final Recipe recipe;

  Future<void> _openYoutube(BuildContext context) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(recipe.youtube),
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      opened = false;
    }
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Видеото не може да се отвори')),
      );
    }
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.teal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: Image.network(
                recipe.img,
                height: 280,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.restaurant, size: 120),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            recipe.name,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          _sectionTitle('Состојки'),
          IngredientsList(ingredients: recipe.ingredients),
          _sectionTitle('Инструкции'),
          Text(
            recipe.instructions,
            style: const TextStyle(fontSize: 16, height: 1.4),
          ),
          if (recipe.youtube.isNotEmpty) ...[
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black87,
                ),
                onPressed: () => _openYoutube(context),
                icon: const Icon(Icons.play_circle_fill, color: Colors.red),
                label: const Text('Погледни на YouTube'),
              ),
            ),
          ],
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
