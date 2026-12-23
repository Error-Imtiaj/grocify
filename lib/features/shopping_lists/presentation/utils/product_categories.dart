
import 'package:flutter/material.dart';
import 'package:grocify/core/theme/app_colors.dart';

class ProductCategory {
  const ProductCategory({
    required this.name,
    required this.color,
    required this.icon,
  });

  final String name;
  final Color color;
  final IconData icon;
}

abstract final class ProductCategories {
  static const List<ProductCategory> all = [
    ProductCategory(
      name: 'Produce',
      color: AppColors.produce,
      icon: Icons.eco_rounded,
    ),
    ProductCategory(
      name: 'Dairy & Eggs',
      color: AppColors.dairy,
      icon: Icons.egg_alt_rounded,
    ),
    ProductCategory(
      name: 'Pantry',
      color: AppColors.pantry,
      icon: Icons.kitchen_rounded,
    ),
    ProductCategory(
      name: 'Meat & Seafood',
      color: AppColors.meat,
      icon: Icons.set_meal_rounded,
    ),
    ProductCategory(
      name: 'Bakery',
      color: AppColors.bakery,
      icon: Icons.bakery_dining_rounded,
    ),
    ProductCategory(
      name: 'Drinks',
      color: AppColors.drinks,
      icon: Icons.local_cafe_rounded,
    ),
    ProductCategory(
      name: 'Other',
      color: AppColors.other,
      icon: Icons.shopping_basket_rounded,
    ),
  ];

  static const String defaultCategory = 'Produce';

  static ProductCategory getByName(String name) {
    return all.firstWhere(
      (category) => category.name == name,
      orElse: () => all.first,
    );
  }

  static List<String> get names {
    return all.map((category) => category.name).toList();
  }
}
