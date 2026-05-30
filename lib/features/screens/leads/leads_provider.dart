import 'package:base_module/base_module.dart';
import 'package:flutter/material.dart';

class LeadsProvider extends BaseProvider {
  int selectedFilter = 0;

  final TextEditingController searchController =
  TextEditingController();

  void changeFilter(int index) {
    selectedFilter = index;
    notifyListeners();
  }
}
