import 'package:app_restaurant/providers/meal_provider.dart';
import 'package:app_restaurant/routes/app_routes.dart';
import 'package:app_restaurant/widgets/category_buttons.dart';
import 'package:app_restaurant/widgets/meal_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key});
  @override
  Widget build(BuildContext context) {

    final provider= context.watch<MealProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Recetas')),
      body: Column(
          children: [
            CategoryButtons(),
            Expanded(child: _buildContent(provider))
          ],
      
      ),
    );
  }
}
Widget _buildContent(MealProvider provider)
{

  if(provider.isLoading)
  {
    return Center(child: CircularProgressIndicator(),);
  }
 if(provider.error != null){
  return Center(child: Text(provider.error!),);
 }

 return ListView.builder(

  itemCount: provider.meals.length,
  itemBuilder: (
    (context, index) => GestureDetector(
      onTap: () {
        debugPrint("Presionó una tarjeta");

        Navigator.pushNamed(context,
         AppRoutes.mealDetail,
         arguments: provider.meals[index]);
      },

      child: MealCard(meal: provider.meals[index]
        ),
    )
  )
  );

}


