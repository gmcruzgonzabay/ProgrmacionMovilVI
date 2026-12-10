import 'package:app_restaurant/models/meals_response.dart';
import 'package:app_restaurant/services/meal_service.dart';
import 'package:material_ui/material_ui.dart';

class MealProvider extends ChangeNotifier {
  //El mensajero que va a la API
  final MealService _service = MealService();
  //Los textos de los botones, categorias
 // final List<String> categories = ['Seafood', 'chicken', 'Pasta', 'Dessert'];
 final List<String> categories=['Seafood', 'chicken', 'Pasta', 'Dessert'];
  String _selectCategory = 'Seafood';
  List<Meal> _meals = [];
  bool _isLoading = false;
  String? _error;

  //getter para obtener los datos

  List<Meal> get meals => _meals;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectCategory;   

  //Metodo que va a detectar la categoria

  Future<void> loadMeals([String? category]) async {
    _selectCategory = category ?? _selectCategory;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _meals = await _service.getMealsByCategory(_selectCategory);
    } catch (e) {
      debugPrint('Error: $e');
      _error = 'No se pudieron cargar las comidas';
    }

    _isLoading = false;
    notifyListeners();
  }
}
