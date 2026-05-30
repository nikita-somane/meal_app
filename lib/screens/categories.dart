import 'package:flutter/material.dart';
import 'package:meal_app/data/dummy_data.dart'; //Provides mock data like availableCategories and dummyMeals.
import 'package:meal_app/screens/meals.dart'; //The screen to show meals filtered by category.
import 'package:meal_app/widgets/category_grid_item.dart'; //A widget to display a category tile in the grid.
import 'package:meal_app/model/category.dart';// Model class for category (with properties like id, title, etc).
import 'package:meal_app/model/meal.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({
    super.key,
    required this.favoriteMeals,
    required this.availableMeals
  });

  final List<Meal> favoriteMeals;
  final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin { // It uses SingleTickerProviderStateMixin to support animations (for AnimationController).
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController( //Initializes _animationController to manage animation when the screen loads.
      vsync: this,
      duration: Duration(milliseconds: 300), // The animation runs for 300 milliseconds.
      lowerBound: 0, //These define the value range the animation controller will animate
      upperBound: 1,
    );
    _animationController.forward(); // starts the animation immediately on screen load.
  }
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectCategory(BuildContext context, Category category) {
    final filteredMeals = widget.availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MealsScreen(
          title: category.title,
          meals: filteredMeals,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
        animation: _animationController,
        child: GridView(
          padding: const EdgeInsets.all(24),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3 / 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          children: [
            for (final category in availableCategories)
              CategoryGridItem(
                category: category,
                isFavorite: widget.favoriteMeals.any(
                      (meal) => meal.categories.contains(category.id),
                ), // TRUE if any favorite meal belongs to this category
                onSelectCategory: () => _selectCategory(context, category),
              ),
          ],
        ),
        //Wraps the entire grid inside a slide animation.
        builder: (context, child) => SlideTransition(
          position: Tween(
                begin: const Offset(0,0.3),
                end: const Offset(0, 0)
          ).animate(
              CurvedAnimation(
              parent: _animationController,
              curve: Curves.easeInOut)),
          child: child,)
    );
  }
}
