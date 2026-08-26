import 'package:get/get.dart';
import 'package:pet_care/app/data/models/notification_model.dart';

class NotificationsController extends GetxController {
  final RxList<NotificationItemModel> notificationsList = <NotificationItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    notificationsList.assignAll([
      NotificationItemModel(
        id: '1',
        title: 'Food Dispenser',
        message: 'Food quantity in case is 45 grams.',
        timeAgo: '2m ago',
      ),
      NotificationItemModel(
        id: '2',
        title: 'Food Dispenser',
        message: "Ferry's mood is abnormal.",
        timeAgo: 'Just now',
      ),
      NotificationItemModel(
        id: '3',
        title: 'Food Dispenser',
        message: 'Time to feed Blacky!',
        timeAgo: '11:18 a.m.',
      ),
      NotificationItemModel(
        id: '4',
        title: 'Vet Reminder',
        message: "Bella's vaccination checkup is scheduled for tomorrow.",
        timeAgo: 'Yesterday',
      ),
    ]);
  }
}
