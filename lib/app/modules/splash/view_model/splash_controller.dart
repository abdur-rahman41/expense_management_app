import 'dart:async';

import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {

  initiate(){
    Timer(Duration(seconds: 3), () {
      // Get.offNamed(PreferenceManager.readData(key: PrefKey.LOGIN_VALUE) == null
      //     ? AppRoutes.LOGIN
      //     : AppRoutes.HOME);
       Get.offNamed(Routes.ONBOARDING);
      // Get.offNamed(Routes.HOME);
       //Get.offNamed(Routes.ONBOARDING);
    });
  }
}