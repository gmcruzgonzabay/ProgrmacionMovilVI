import 'package:app_restaurant/providers/meal_provider.dart';
import 'package:app_restaurant/routes/app_routes.dart';
import 'package:app_restaurant/screens/meals_screen.dart';
import 'package:app_restaurant/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() async {
  // final meals= await MealService().getMealsByCategory('Seafood');
  //debugPrint('Primera Comida:${meals.first.strMeal}');
  //   debugPrint('Su Pais:${meals[3].strCountry}');
  //   debugPrint('Llegaron ${meals.length} comidas');        // ← 2° mira la consola
  // debugPrint('Primera comida: ${meals.first.strMeal}');
  // debugPrint('Su país: ${meals.first.strCountry}');

  runApp(
    ChangeNotifierProvider(
      create: (_) => MealProvider()..loadMeals(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recetas',
      debugShowCheckedModeBanner: false,

      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,

      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.meals,
      routes: AppRoutes.routes,

    );
  }
}
