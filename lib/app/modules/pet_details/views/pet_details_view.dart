import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_strings.dart';
import '../controllers/pet_details_controller.dart';

class PetDetailsView extends GetView<PetDetailsController> {
  const PetDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final pet = controller.pet;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.petDetails),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Header Card / Avatar
              Center(
                child: CircleAvatar(
                  radius: 54,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                  child: Text(
                    pet.name[0],
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                pet.name,
                style: theme.textTheme.displayLarge?.copyWith(
                  fontSize: 28,
                ),
              ),
              Text(
                '${pet.breed} (${pet.species})',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),

              // Stats Row
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      label: 'Age',
                      value: '${pet.ageYears} yrs',
                      icon: Icons.cake,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      label: 'Weight',
                      value: '${pet.weightKg} kg',
                      icon: Icons.scale,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Details List
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.calendar_today, color: AppColors.primary),
                        title: const Text('Last Vet Checkup'),
                        subtitle: Text(pet.lastCheckup),
                      ),
                      const Divider(),
                      Obx(() => SwitchListTile(
                            secondary: Icon(
                              Icons.verified_user,
                              color: controller.isVaccinated.value
                                  ? AppColors.success
                                  : AppColors.error,
                            ),
                            title: const Text('Vaccinated'),
                            subtitle: Text(
                              controller.isVaccinated.value
                                  ? 'Up to date'
                                  : 'Action required',
                            ),
                            value: controller.isVaccinated.value,
                            onChanged: (_) => controller.toggleVaccination(),
                          )),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
