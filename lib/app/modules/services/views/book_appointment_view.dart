import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';
import 'package:pet_care/app/data/models/service_provider_model.dart';
import '../controllers/services_controller.dart';

class BookAppointmentView extends GetView<ServicesController> {
  const BookAppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    final ServiceProviderModel provider =
        (Get.arguments as ServiceProviderModel?) ?? controller.providers[0];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.white, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          provider.name,
          style: const TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Choose a Date Section
              const Text(
                'Choose a Date',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 12),

              // Calendar Card Mockup (August 2026)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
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
                  children: [
                    // Month Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'August 2026',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Days of Week Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        _CalendarHeaderCell('M'),
                        _CalendarHeaderCell('Tu'),
                        _CalendarHeaderCell('W'),
                        _CalendarHeaderCell('Th'),
                        _CalendarHeaderCell('Fr'),
                        _CalendarHeaderCell('Sa'),
                        _CalendarHeaderCell('Su'),
                      ],
                    ),
                    const Divider(height: 20),

                    // Calendar Grid Days
                    _buildCalendarGrid(),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Pick a Time Section
              const Text(
                'Pick a Time',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 14),

              // Time Slots Grid (2 columns x 3 rows)
              Obx(() => GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 2.8,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: controller.timeSlots.length,
                    itemBuilder: (context, index) {
                      final slot = controller.timeSlots[index];
                      final isSelected = controller.selectedTimeSlot.value == slot;
                      return GestureDetector(
                        onTap: () => controller.selectTimeSlot(slot),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.border,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: AppColors.primary.withValues(alpha: 0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Center(
                            child: Text(
                              slot,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? AppColors.white : AppColors.black,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  )),
              const SizedBox(height: 36),

              // Final Book Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Get.snackbar(
                      'Appointment Booked!',
                      'Confirmed with ${provider.name} at ${controller.selectedTimeSlot.value} AM.',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: AppColors.primary,
                      colorText: AppColors.white,
                      duration: const Duration(seconds: 4),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'Book an Appointment',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.chevron_right_rounded, size: 22),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    // Representative August 2026 days grid matching photo design
    final days = [
      '29', '30', '31', '1', '2', '3', '4',
      '5', '6', '7', '8', '9', '10', '11',
      '12', '13', '14', '15', '16', '17', '18',
      '19', '20', '21', '22', '23', '24', '25',
      '26', '27', '28', '29', '30', '1', '2',
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1.2,
      ),
      itemCount: days.length,
      itemBuilder: (context, index) {
        final dayStr = days[index];
        final isCurrentMonth = index >= 3 && index <= 32;
        final isSelectedDate = dayStr == '27' && isCurrentMonth;

        return Obx(() {
          return Center(
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isSelectedDate ? AppColors.primary : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  dayStr,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelectedDate ? FontWeight.bold : FontWeight.normal,
                    color: isSelectedDate
                        ? AppColors.white
                        : isCurrentMonth
                            ? AppColors.black
                            : AppColors.lightGrey,
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}

class _CalendarHeaderCell extends StatelessWidget {
  final String label;
  const _CalendarHeaderCell(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: AppColors.mutedBlue,
      ),
    );
  }
}
