import 'package:base_module/base_module.dart';

class TaskProvider extends BaseProvider {
  int selectedTab = 0;

  void changeTab(int index) {
    selectedTab = index;
    notifyListeners();
  }
}
