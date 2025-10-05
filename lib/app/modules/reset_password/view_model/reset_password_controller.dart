import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController{
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  FocusNode newPasswordFocus = FocusNode();
  FocusNode confirmPasswordFocus = FocusNode();
  RxBool isSubmitted = false.obs;
  RxBool isNewPasswordFocusedBorder = false.obs;
  RxBool isConfirmPasswordFocusedBorder = false.obs;
  RxBool isNewPasswordObscure = false.obs;
  RxBool isConfirmPasswordObscure = true.obs;


  @override
  void onInit() {
    super.onInit();


    newPasswordFocus.addListener(() {

      if (newPasswordFocus.hasFocus) {
        isNewPasswordFocusedBorder.value = true;
      } else {
        isNewPasswordFocusedBorder.value = false;
      }

    });

    confirmPasswordFocus.addListener(() {

      if (confirmPasswordFocus.hasFocus) {
        isConfirmPasswordFocusedBorder.value = true;
      } else {
        isConfirmPasswordFocusedBorder.value = false;
      }

    });

  }

}