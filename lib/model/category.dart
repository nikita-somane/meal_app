import 'package:flutter/material.dart';
class Category{
  const Category({
    required this.id,
    required this.title,
    this.color = Colors.orange
  });

  final String id; // A unique string to identify this category.
  final String title; // The display name
  final Color color; // Background color for the category (used in the grid tile). If not specified, defaults to orange.
}