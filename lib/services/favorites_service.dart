import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe.dart';
import 'meal_service.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_recipes';
  final MealService _mealService = MealService();

  Future<bool> isFavorite(String recipeId) async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];
    return favoritesJson.contains(recipeId);
  }

  Future<void> toggleFavorite(String recipeId) async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];
    
    if (favoritesJson.contains(recipeId)) {
      favoritesJson.remove(recipeId);
    } else {
      favoritesJson.add(recipeId);
    }
    
    await prefs.setStringList(_favoritesKey, favoritesJson);
  }

  Future<List<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  Future<List<Recipe>> getFavoriteRecipes() async {
    final favoriteIds = await getFavoriteIds();
    if (favoriteIds.isEmpty) return [];

    final recipes = <Recipe>[];
    for (final id in favoriteIds) {
      try {
        final recipe = await _mealService.getRecipeById(id);
        recipes.add(recipe);
      } catch (e) {
        continue;
      }
    }
    return recipes;
  }
}

