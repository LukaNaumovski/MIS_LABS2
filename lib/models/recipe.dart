class Ingredient {
  final String name;
  final String measurement;

  Ingredient({required this.name, required this.measurement});
}

class Recipe {
  final String id;
  final String name;
  final String image;
  final String instructions;
  final List<Ingredient> ingredients;
  final String? youtubeUrl;

  Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.ingredients,
    this.youtubeUrl,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];
    
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      
      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add(Ingredient(
          name: ingredient.toString().trim(),
          measurement: measure?.toString().trim() ?? '',
        ));
      }
    }

    return Recipe(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredients,
      youtubeUrl: json['strYoutube']?.toString().isEmpty == false 
          ? json['strYoutube'] 
          : null,
    );
  }
}

