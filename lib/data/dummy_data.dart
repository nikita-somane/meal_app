import 'package:meal_app/model/category.dart';
import 'package:flutter/material.dart';
import 'package:meal_app/model/meal.dart';

// This list contains all the meal categories that will appear as grid items on your Categories Screen.
const availableCategories = [
  Category(id: 'c1',
      title: 'Italian',
  color: Colors.purple,
  ),
  Category(id: 'c2',
    title: 'Quick & Easy',
    color: Colors.red,
  ),
  Category(id: 'c3',
    title: 'Hamburgers',
    color: Colors.orange,
  ),
  Category(id: 'c4',
    title: 'German',
    color: Colors.amber,
  ),
  Category(id: 'c5',
    title: 'Light & Lovely',
    color: Colors.blue,
  ),
  Category(id: 'c6',
    title: 'Exotic',
    color: Colors.green,
  ),
  Category(id: 'c7',
    title: 'Breakfast',
    color: Colors.lightBlue,
  ),
  Category(id: 'c8',
    title: 'Asian',
    color: Colors.lightGreen,
  ),
  Category(id: 'c9',
    title: 'French',
    color: Colors.pink,
  ),
  Category(id: 'c10',
    title: 'Summer',
    color: Colors.teal,
  ),
];

//List of Meals
const dummyMeals = [
  Meal(
    id:'m1',
    categories: [
      'c1',
      'c2',
    ],
    title:'Spaghetti with Tomato Sauce',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
    'https://www.giallozafferano.com/images/228-22832/spaghetti-with-tomato-sauce_1200x800.jpg',
  duration: 20,
    ingredients: [
      '4 Tomatoes',
      '1 Tablespoon of Olive Oil',
      '1 Onion',
      '250g Spaghetti',
      'Spices',
      'Cheese (optional)'
    ],
      steps: [
        'cut the tomatoes and the onion into small pieces. ',
        'Boil some water - add salt to it once it boils.',
        'Put the spaghetti into the boiling water - they should be done in ',
        'In the meantime, heaten up some olive oil add the cut onion.',
        'After  minutes,add the tomato pieces,salt,pepper and your other',
        'The sauce will be done once the spaghetti are.',
        'Feel free to add some cheese on top of the finished dish.'
      ],
    isGlutenFree: false,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),
  Meal(
    id: 'm2',
    categories: ['c2', 'c5'],
    title: 'Toast Hawaii',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl: 'https://pretzelandme.blog/wp-content/uploads/2022/10/Toast-Hawaii-1.jpg',
    duration: 10,
    ingredients: ['1 Slice White Bread', '1 Slice Ham', '1 Slice Pineapple', '1-2 Slices Cheese', 'Butter'],
    steps: [
      'Butter one side of the bread.',
      'Layer ham, pineapple, and cheese on the bread.',
      'Bake in the oven until cheese is melted and golden brown.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm3',
    categories: ['c3'],
    title: 'Classic Hamburger',
    affordability: Affordability.pricey,
    complexity: Complexity.simple,
    imageUrl: 'https://brookrest.com/wp-content/uploads/2020/05/AdobeStock_282247995-scaled.jpeg',
    duration: 15,
    ingredients: ['Buns', 'Beef Patty', 'Lettuce', 'Tomato', 'Cheese', 'Pickles', 'Ketchup', 'Onions'],
    steps: [
      'Grill the beef patty.',
      'Toast the buns.',
      'Assemble with all toppings and condiments.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm4',
    categories: ['c4'],
    title: 'Wiener Schnitzel',
    affordability: Affordability.luxurious,
    complexity: Complexity.hard,
    imageUrl: 'https://2.bp.blogspot.com/-MIfe62kC5D8/TdVbOpP_v5I/AAAAAAAAACM/UDm6wm9LPfA/s1600/DSC_0261.JPG',
    duration: 30,
    ingredients: ['8 Veal Cutlets', '4 Eggs', 'Salt', 'Flour', 'Breadcrumbs', 'Butter', 'Oil'],
    steps: [
      'Tenderize veal and season with salt.',
      'Dip in flour, eggs, and breadcrumbs.',
      'Fry in hot butter and oil until golden brown.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  Meal(
    id: 'm5',
    categories: ['c2', 'c5', 'c7'],
    title: 'Pancakes',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl: 'https://evoke.ie/wp-content/uploads/2019/03/pancakes.jpg',
    duration: 20,
    ingredients: ['Flour', 'Milk', 'Eggs', 'Sugar', 'Butter', 'Baking Powder'],
    steps: [
      'Mix all ingredients into a smooth batter.',
      'Pour onto a hot griddle.',
      'Cook until bubbles form and flip until golden brown.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm6',
    categories: ['c6'],
    title: 'Chicken Curry',
    affordability: Affordability.pricey,
    complexity: Complexity.challenging,
    imageUrl: 'https://slurrp.club/wp-content/uploads/2019/03/DSC_0889.jpg',
    duration: 45,
    ingredients: ['Chicken', 'Coconut Milk', 'Spices', 'Onions', 'Garlic', 'Ginger'],
    steps: [
      'Cook onions, garlic, and ginger.',
      'Add spices and chicken pieces.',
      'Pour in coconut milk and simmer until chicken is tender.'
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  Meal(
    id: 'm7',
    categories: ['c8'],
    title: 'Sushi',
    affordability: Affordability.luxurious,
    complexity: Complexity.challenging,
    imageUrl: 'https://www.tastingtable.com/img/gallery/sushi-lovers-tell-tasting-table-their-go-to-sushi-roll-exclusive-survey/l-intro-1670519473.jpg',
    duration: 60,
    ingredients: ['Sushi Rice', 'Nori', 'Raw Fish', 'Avocado', 'Soy Sauce', 'Wasabi'],
    steps: [
      'Prepare sushi rice.',
      'Place rice on nori and add fillings.',
      'Roll tightly and cut into slices.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  Meal(
    id: 'm8',
    categories: ['c9'],
    title: 'Crêpes',
    affordability: Affordability.affordable,
    complexity: Complexity.hard,
    imageUrl: 'https://www.thespruceeats.com/thmb/VYEbpsK0fCzdGsKupXQVi22-2dU=/2500x1668/filters:fill(auto,1)/crepes-2500-56a210a33df78cf772719028.jpg',
    duration: 25,
    ingredients: ['Flour', 'Milk', 'Eggs', 'Butter', 'Sugar', 'Optional Fillings'],
    steps: [
      'Make a thin batter and let it rest.',
      'Pour into a hot pan and cook on both sides.',
      'Add desired fillings like Nutella, fruits, or sugar.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm9',
    categories: ['c1', 'c5'],
    title: 'Caprese Salad',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl: 'https://healthychristianhome.com/wp-content/uploads/2020/07/caprese-salad-10-1-2500x1660.jpg',
    duration: 10,
    ingredients: ['Tomatoes', 'Mozzarella', 'Basil', 'Olive Oil', 'Salt', 'Pepper'],
    steps: [
      'Slice tomatoes and mozzarella.',
      'Arrange on plate with basil.',
      'Drizzle with olive oil and season.'
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm10',
    categories: ['c9','c10'],
    title: 'Summer Fruit Salad',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl: 'https://veganinthefreezer.com/wp-content/uploads/2021/08/Summer-Fruit-Salad-17-scaled.jpg',
    duration: 10,
    ingredients: ['Strawberries', 'Blueberries', 'Melon', 'Grapes', 'Mint Leaves', 'Lemon Juice'],
    steps: [
      'Chop all fruits into bite-sized pieces.',
      'Mix in a bowl with lemon juice.',
      'Garnish with fresh mint.'
    ],
    isGlutenFree: true,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),
];

