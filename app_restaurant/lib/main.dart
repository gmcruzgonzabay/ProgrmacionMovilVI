

import 'package:app_restaurant/services/meal_service.dart';
import 'package:material_ui/material_ui.dart';

void main() async {

  final meals= await MealService().getMealsByCategory('Seafood');
  //debugPrint('Primera Comida:${meals.first.strMeal}');
    debugPrint('Su Pais:${meals[3].strCountry}');

  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home:Scaffold(body: Center(child: Text('Mira la consola'),),),
    );
  }
}