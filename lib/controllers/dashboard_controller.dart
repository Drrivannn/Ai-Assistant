import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Reactive variable for the current tab index
  final selectedIndex = 0.obs;

  // Method to update the index
  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
