class Recipe {
  final String title;
  final String imageUrl;
  final String shortDescription;
  final List<String> ingredients;
  final List<String> steps;
  final int servings;
  final String duration;
  final String difficulty;

  const Recipe({
    required this.title,
    required this.imageUrl,
    required this.shortDescription,
    required this.ingredients,
    required this.steps,
    this.servings = 4,
    this.duration = '30 phút',
    this.difficulty = 'Dễ',
  });
}
