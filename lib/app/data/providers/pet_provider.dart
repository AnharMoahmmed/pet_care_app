import '../models/pet_model.dart';

class PetProvider {
  Future<List<PetModel>> fetchPets() async {
    // Simulated network delay
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      PetModel(
        id: '1',
        name: 'Milo',
        species: 'Dog',
        breed: 'Golden Retriever',
        ageYears: 3,
        weightKg: 28.5,
        imageUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?w=500',
        isVaccinated: true,
        lastCheckup: '2026-06-15',
      ),
      PetModel(
        id: '2',
        name: 'Luna',
        species: 'Cat',
        breed: 'Siamese',
        ageYears: 2,
        weightKg: 4.2,
        imageUrl: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=500',
        isVaccinated: true,
        lastCheckup: '2026-07-02',
      ),
      PetModel(
        id: '3',
        name: 'Charlie',
        species: 'Bird',
        breed: 'Cockatiel',
        ageYears: 1,
        weightKg: 0.1,
        imageUrl: 'https://images.unsplash.com/photo-1522858547137-f1dcec554f55?w=500',
        isVaccinated: false,
        lastCheckup: '2026-04-10',
      ),
      PetModel(
        id: '4',
        name: 'Oliver',
        species: 'Cat',
        breed: 'British Shorthair',
        ageYears: 4,
        weightKg: 5.8,
        imageUrl: 'https://images.unsplash.com/photo-1573865526739-10659fec78a5?w=500',
        isVaccinated: true,
        lastCheckup: '2026-05-20',
      ),
    ];
  }
}
