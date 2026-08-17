class PetModel {
  final String id;
  final String name;
  final String species;
  final String breed;
  final int ageYears;
  final double weightKg;
  final String imageUrl;
  final bool isVaccinated;
  final String lastCheckup;

  PetModel({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.ageYears,
    required this.weightKg,
    required this.imageUrl,
    required this.isVaccinated,
    required this.lastCheckup,
  });

  factory PetModel.fromJson(Map<String, dynamic> json) {
    return PetModel(
      id: json['id'] as String,
      name: json['name'] as String,
      species: json['species'] as String,
      breed: json['breed'] as String,
      ageYears: (json['ageYears'] as num).toInt(),
      weightKg: (json['weightKg'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      isVaccinated: json['isVaccinated'] as bool? ?? false,
      lastCheckup: json['lastCheckup'] as String? ?? 'N/A',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'breed': breed,
      'ageYears': ageYears,
      'weightKg': weightKg,
      'imageUrl': imageUrl,
      'isVaccinated': isVaccinated,
      'lastCheckup': lastCheckup,
    };
  }
}
