enum Allergen {
  milk('Молоко'),
  eggs('Яйца'),
  gluten('Глютен'),
  nuts('Орехи'),
  fish('Рыба');

  const Allergen(this.title);
  final String title;

  static Set<Allergen> fromJson(Object? json) => {
    for (final name in json as List? ?? const []) values.byName(name as String),
  };
}

enum Meal {
  breakfast('Завтрак'),
  lunch('Обед'),
  snack('Полдник'),
  dinner('Ужин');

  const Meal(this.title);
  final String title;
}

class ChildProfile {
  const ChildProfile({
    this.name = '',
    this.age = 3,
    this.allergens = const {},
    this.excluded = '',
  });

  factory ChildProfile.fromJson(Map<String, dynamic> json) => ChildProfile(
    name: json['name'] as String,
    age: json['age'] as int,
    allergens: Allergen.fromJson(json['allergens']),
    excluded: json['excluded'] as String,
  );

  final String name;
  final int age;
  final Set<Allergen> allergens;

  /// Продукты через запятую, которые родитель исключил вручную.
  final String excluded;

  List<String> get excludedWords => [
    for (final word in excluded.toLowerCase().split(','))
      if (word.trim().isNotEmpty) word.trim(),
  ];

  ChildProfile copyWith({
    String? name,
    int? age,
    Set<Allergen>? allergens,
    String? excluded,
  }) => ChildProfile(
    name: name ?? this.name,
    age: age ?? this.age,
    allergens: allergens ?? this.allergens,
    excluded: excluded ?? this.excluded,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'allergens': [for (final a in allergens) a.name],
    'excluded': excluded,
  };
}

class Ingredient {
  const Ingredient(this.name, this.amount, this.unit);

  final String name;
  final int amount;
  final String unit;

  String get amountText => '$amount $unit';
}

class Recipe {
  Recipe.fromJson(Map<String, dynamic> json)
    : id = json['id'] as String,
      title = json['title'] as String,
      emoji = json['emoji'] as String,
      meal = Meal.values.byName(json['meal'] as String),
      minAge = json['minAge'] as int,
      minutes = json['minutes'] as int,
      allergens = Allergen.fromJson(json['allergens']),
      ingredients = [
        for (final i in json['ingredients'] as List)
          Ingredient(
            i['name'] as String,
            i['amount'] as int,
            i['unit'] as String,
          ),
      ],
      steps = [for (final s in json['steps'] as List) s as String];

  final String id;
  final String title;
  final String emoji;
  final Meal meal;
  final int minAge;
  final int minutes;
  final Set<Allergen> allergens;
  final List<Ingredient> ingredients;
  final List<String> steps;

  bool suits(ChildProfile child) =>
      child.age >= minAge &&
      allergens.intersection(child.allergens).isEmpty &&
      !ingredients.any(
        (i) => child.excludedWords.any(i.name.toLowerCase().contains),
      );
}

class Product {
  Product.fromJson(Map<String, dynamic> json)
    : barcode = json['barcode'] as String,
      name = json['name'] as String,
      emoji = json['emoji'] as String,
      allergens = Allergen.fromJson(json['allergens']),
      composition = json['composition'] as String;

  final String barcode;
  final String name;
  final String emoji;
  final Set<Allergen> allergens;
  final String composition;
}
