import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:ousadbazar/app/core/helper/auth_helper.dart';

import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  Future<void> initializeApp() async {
    try {
      AuthHelper().loadItems();
    } catch (e) {
      debugPrint('SplashController AuthHelper error: $e');
    }

    await Future.delayed(2500.milliseconds);
    Get.offNamed(Routes.DASHBOARD);
  }
}
