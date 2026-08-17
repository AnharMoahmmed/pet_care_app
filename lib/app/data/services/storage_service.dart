import 'package:get/get.dart';

class StorageService extends GetxService {
  Future<StorageService> init() async {
    // Perform async initialization tasks here (e.g. Shared Preferences, Hive, Firebase)
    return this;
  }

  bool get isLoggedIn => true;
}
