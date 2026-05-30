import 'package:base_module/base_module.dart';
import 'package:flutter/material.dart';

import '../../../core/utils.dart';
import '../../../routes/route_names.dart';

class OnboardingProvider extends BaseProvider {
  int currentPage = 0;

  void nextPage() {
    if (currentPage < pages.length - 1) {
      currentPage++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      currentPage--;
      notifyListeners();
    }
  }
}
