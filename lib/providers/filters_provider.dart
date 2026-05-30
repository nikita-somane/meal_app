import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_app/providers/meals_provider.dart';

enum Filter {
  glutenFree,
  lactoseFree,
  vegetarian,
  vegan,
}

class FiltersNotifier extends StateNotifier<Map<Filter,bool>>{
  FiltersNotifier() : super({  // Initializes all filters to false
    Filter.glutenFree: false,
    Filter.lactoseFree:false,
    Filter.vegetarian:false,
    Filter.vegan:false
  });

  //Used when you update all filters
  void setFilters(Map<Filter,bool>chosenFilters){
    state = chosenFilters;
  }
  // This updates only one filter while keeping the others unchanged.
  void setFilter(Filter filter,bool isActive){
    state = {
      ...state, // Copy the existing map
      filter: isActive, // // Override the another filter
    };
  }
}

final filtersProvider = StateNotifierProvider<FiltersNotifier,Map<Filter,bool>>(
        (ref) => FiltersNotifier(),
);

final filteredMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilters = ref.watch(filtersProvider);
  return meals.where((meal) {
    // meals is a list of all meals
    // .where((meal) applies a condition to each meal and includes only those that return true.
    //availableMeals will hold the filtered list.
    if (activeFilters[Filter.glutenFree]! && !meal.isGlutenFree) { // If the user enabled the gluten-free filter,and this meal is not gluten-free, then exclude it.
      return false;
    }
    if (activeFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
      return false;
    }
    if (activeFilters[Filter.vegetarian]! && !meal.isVegetarian) {
      return false;
    }
    if (activeFilters[Filter.vegan]! && !meal.isVegan) {
      return false;
    }
    return true;
  }).toList();

});