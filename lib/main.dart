import 'package:material_ui/material_ui.dart';

import 'screens/details.dart';
import 'screens/home.dart';
import 'screens/meals.dart';
import 'screens/random.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Рецепти',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const MyHomePage(title: 'Рецепти - 236006'),
        "/meals": (context) => const MealsPage(),
        "/details": (context) => const DetailsPage(),
        "/random": (context) => const RandomPage(),
      },
    );
  }
}
