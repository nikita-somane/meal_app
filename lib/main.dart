import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meal_app/screens/tabs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.dark,
      seedColor: const Color.fromARGB(255, 131, 57, 0), //Generates a dark color scheme based on the seed color (brownish-orange)
  ),
  textTheme: GoogleFonts.latoTextTheme(), //Applies the Lato font from Google Fonts to all text widgets.
);
void  main(){
  runApp(const ProviderScope(
    child: App()));
}

class App extends  StatelessWidget{
  const App({super.key});

  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    theme: theme, //Applies the custom theme you defined earlier.
    home: const TabsScreen(), //Sets the CategoriesScreen as the first screen shown.
  );
  }
}