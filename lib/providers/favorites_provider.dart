import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_app/model/meal.dart';

class FavoriteMealsNotifier extends StateNotifier<List<Meal>>{
  FavoriteMealsNotifier() : super([]); // Initializes the state to an empty list(no favorite by default)
  
  bool toggleMealFavoriteStatus(Meal meal){
    final mealIsFavorite = state.contains(meal); // Checks if a meal is already in the favorites list.
    if (mealIsFavorite) {
      state = state.where((m) => m.id != meal.id).toList(); // If it is already favorite, it removes it:
      return false; // Removed from favorites
    }
    else { // If it is not a favorite, it adds it
      state = [...state, meal];
      return true; // Added to favorites
    }
  }
}
final favoriteMealsProvider = StateNotifierProvider<FavoriteMealsNotifier,List<Meal>>((ref) {
  return FavoriteMealsNotifier();
});