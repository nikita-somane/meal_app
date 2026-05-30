import 'package:flutter/material.dart';
import 'package:meal_app/about_us.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_app/screens/categories.dart';
import 'package:meal_app/screens/filters.dart';
import 'package:meal_app/screens/meals.dart';
import 'package:meal_app/widgets/main_drawer.dart';
import 'package:meal_app/providers/favorites_provider.dart';
import 'package:meal_app/providers/filters_provider.dart';

const kInitialFilters = {   //Initial filter settings all filters are off  by default.
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class TabsScreen extends ConsumerStatefulWidget{
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedPageIndex = 0; //tracks which tab is currently selected

  //update selected tab index
  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == 'filters') {
      await Navigator.of(context).push<Map<Filter, bool>>(
        MaterialPageRoute(builder: (ctx) => const FiltersScreen(),),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoriteMeals = ref.watch(favoriteMealsProvider); // Favorite meals
    final availableMeals = ref.watch(filteredMealsProvider);
    // Defines a list of screen widgets and their titles for each tab
    final pages = [
      {
        'page': CategoriesScreen(
          favoriteMeals: favoriteMeals,
          availableMeals: availableMeals,
        ),
        'title': 'Categories',
      },
      {
        'page': MealsScreen(
          meals: favoriteMeals,
        ),
        'title': 'Your Favorites',
      },
      {
        'page': const AboutUs(),
        'title': 'About Us',
      },
    ];

    final currentPage = pages[_selectedPageIndex]; // pick current tab's screen and title

    return Scaffold(
      appBar: AppBar(title: Text(currentPage['title'] as String)),
      drawer: MainDrawer(onSelectScreen: _setScreen),
      body: currentPage['page'] as Widget, //Displays the content for the selected tab
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About Us'),
        ],
      ),
    );
  }
}
