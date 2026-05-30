import 'package:base_module/base_module.dart';
import 'package:flutter/material.dart';

import '../../../routes/route_names.dart';

class SignInProvider extends BaseProvider {
  bool showPassword = false;

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  void togglePassword() {
    showPassword = !showPassword;
    notifyListeners();
  }

  void login(BuildContext context) {
    /// LOGIN API
  }
}