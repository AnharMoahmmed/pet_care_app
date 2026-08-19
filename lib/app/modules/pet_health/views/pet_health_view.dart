import 'package:flutter/material.dart';
import '../../../core/values/app_colors.dart';

class PetHealthView extends StatelessWidget {
  const PetHealthView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          leading: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.white, size: 20),
          title: const Text(
            'Pet Health',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications, color: AppColors.white),
              onPressed: () {},
            ),
          ],
          bottom: const TabBar(
            indicatorColor: AppColors.white,
            indicatorWeight: 3,
            labelColor: AppColors.white,
            unselectedLabelColor: Color(0xD8FFFFFF),
            labelStyle: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Fredoka'),
            tabs: [
              Tab(text: 'Wellness'),
              Tab(text: 'Medical Records'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _WellnessTab(),
            _MedicalRecordsTab(),
          ],
        ),
      ),
    );
  }
}

// Tab 1: Wellness Tab View
class _WellnessTab extends StatelessWidget {
  const _WellnessTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Vaccinations Section
          _buildHeaderRow('Vaccinations', onSeeAll: () {}),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildHealthCard(
                  title: 'Rabies vaccination',
                  date: '24th Jan 2022',
                  doctor: 'Dr. Nambiar',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHealthCard(
                  title: 'Calicivirus',
                  date: '12th Feb 2022',
                  doctor: 'Dr. Rosan',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Allergies Section
          _buildHeaderRow('Allergies', onSeeAll: () {}),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildHealthCard(
                  title: 'Skin Allergies',
                  date: 'May be accompanied by gastrointestinal symptoms',
                  doctor: 'Dr. Jerry',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHealthCard(
                  title: 'Food Allergies',
                  date: 'Vomiting and diarrhea or dermatologic signs',
                  doctor: 'Dr. Klein',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Appointments Section
          const Text(
            'Appointments',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                const Text(
                  "When you schedule an appointment, you'll see it here. Let's set your first appointment.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.mutedBlue,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 120,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Start',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Tab 2: Medical Records Tab View
class _MedicalRecordsTab extends StatelessWidget {
  const _MedicalRecordsTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Past Vaccinations Section
          _buildHeaderRow('Past vaccinations', onSeeAll: () {}),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildHealthCard(
                  title: 'Rabies vaccination',
                  date: 'Mon 24 Jan',
                  doctor: 'Dr. Green',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHealthCard(
                  title: 'Calicivirus',
                  date: 'Tue 12 Feb',
                  doctor: 'Dr. Rosan',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Past Treatments Section
          const Text(
            'Past Treatments',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 12),

          // Sub-header: Allergies
          const Text(
            'Allergies',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildHealthCard(
                  title: 'Skin Allergies',
                  date: 'Wed 13 Mar',
                  doctor: 'Dr. Jerry',
                  hasChevron: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHealthCard(
                  title: 'Food Allergies',
                  date: 'Thu 14 Apr',
                  doctor: 'Dr. Klein',
                  hasChevron: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Sub-header: Cough
          const Text(
            'Cough',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildHealthCard(
                  title: 'Kennel Cough',
                  date: 'Wed 15 May',
                  doctor: 'Dr. Jerry',
                  hasChevron: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHealthCard(
                  title: 'Canine Cough',
                  date: 'Wed 16 Jun',
                  doctor: 'Dr. Belma',
                  hasChevron: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // See All Link
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'See all',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Reusable Health Card Widget
Widget _buildHealthCard({
  required String title,
  required String date,
  required String doctor,
  bool hasChevron = false,
}) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D000000),
          blurRadius: 10,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
            ),
            if (hasChevron)
              const Icon(Icons.chevron_right, size: 18, color: AppColors.mutedBlue),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          date,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.mutedBlue,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          doctor,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    ),
  );
}

Widget _buildHeaderRow(String title, {required VoidCallback onSeeAll}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
      GestureDetector(
        onTap: onSeeAll,
        child: Row(
          children: const [
            Text(
              'See all',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 2),
            Icon(Icons.chevron_right, size: 16, color: AppColors.primary),
          ],
        ),
      ),
    ],
  );
}
