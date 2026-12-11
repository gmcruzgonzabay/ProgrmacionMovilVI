
import 'package:app_restaurant/screens/meal_detail.dart';
import 'package:app_restaurant/screens/meals_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  static String meals= '/meals';
  static String mealDetail='/meal-detail';

//Map<String, Widget Function(BuildContext context)> routes = 
  
static final Map<String,WidgetBuilder>  routes={

  meals:(context) => MealsScreen(),
  mealDetail:(context) => MealDetailScreen()

};

}