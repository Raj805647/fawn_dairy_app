import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:base_module/providers/base_providers.dart';

import '../../../routes/route_names.dart';

class SplashProvider extends BaseProvider {
  void initialize(BuildContext context) {
    Timer(const Duration(seconds: 4), () {
      /// NAVIGATION
      navigateAndClearStack(context, RouteNames.signInScreen);
    });
  }
}
