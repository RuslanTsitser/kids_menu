enum Allergen {
  milk('Молоко'),
  eggs('Яйца'),
  gluten('Глютен'),
  nuts('Орехи'),
  fish('Рыба');

  const Allergen(this.title);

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
    allergens: {
      for (final name in json['allergens'] as List)
        Allergen.values.byName(name as String),
    },
    excluded: json['excluded'] as String,
  );

  final String name;
  final int age;
  final Set<Allergen> allergens;

  /// Продукты через запятую, которые родитель исключил вручную.
  final String excluded;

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
    'allergens': [for (final allergen in allergens) allergen.name],
    'excluded': excluded,
  };
}
