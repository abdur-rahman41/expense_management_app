import 'dart:ui';

import 'package:get/get.dart';

class ErrorMessage{

  static error(String message)=>
      Get.snackbar(
        'Error',
        message,
        backgroundColor: Color(0xffFF0000),
        colorText: Color(0xffFFFFFF),
      );
}