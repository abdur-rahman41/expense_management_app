import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';

import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class LoginView extends  GetView<LoginController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,

      body: Obx(()=> controller.isLoading.value == true ? Center(child: CircularProgressIndicator(),) : SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
          margin: EdgeInsets.symmetric(vertical: 64),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  alignment: Alignment.center,
                  child: Image.asset('assets/images/splash.png')),
              GestureDetector(
                  onTap: (){
                    // Get.toNamed(Routes.ONBOARDING);
                  },
                  child: Text('monex',style: TextStyle(fontSize: 24,fontWeight: FontWeight.w800),)),
              SizedBox(height: 50,),
              Obx(()=>
                  CommonInputField.inputField(
                      focusNode:controller.userNameFocus ,
                      focusBorder: controller.userNameFocusedBorder.value,
                      prefixIcon: Icon(Icons.person),
                      controller: controller.userNameController,
                      hint: 'UserName'),

              ),

              SizedBox(height: 16,),
              Obx(()=>
                  CommonInputField.inputField(
                      isObSecure: controller.isPasswordObscure.value,
                      focusNode: controller.passwordFocus,
                      focusBorder: controller.passwordFocusedBorder.value,
                      prefixIcon: Icon(Icons.lock),
                      controller: controller.userNameController,
                      hint: 'Password',
                      suffixIcon: GestureDetector(
                          onTap: (){
                            controller.isPasswordObscure.value =!controller.isPasswordObscure.value;
                          },
                          child: Icon( controller.isPasswordObscure.value == false ? Icons.visibility_off  : Icons.visibility))
                  ),
              ),

              SizedBox(height: 16,),
              CommonElevatedButton.btn(
                  onPressed: (){
                    Get.toNamed(Routes.HOME);
                    // Get.toNamed(Routes.HOME);

                  }, text: 'LOGIN',btnColor: Color(0xff264DF0)),
              SizedBox(height: 24,),
              GestureDetector(
                onTap: (){
                  Get.toNamed(Routes.RESET_PASSWORD);

                },
                child: Container(
                  child: Text('FORGOT PASSWORD',style: TextStyle(color: Color(0xFFAAB0B5),fontWeight: FontWeight.w500),),
                ),
              ),
              SizedBox(height: 16),
              Container(child: Text('Or'),),
              SizedBox(height: 16),
              GestureDetector(
                onTap: (){
                  var userId = PreferenceManager.readData(key: 'user-id');
                  // controller.signInWithGoogle();
                  if(userId == null)
                    {
                      controller.signInWithGoogle();
                    }
                  else{
                    Get.toNamed(Routes.HOME,arguments: [controller.User]);
                  }

                },
                child:  CommonElevatedButton.authButton(text: 'CONTNUE WITH GOOGLE',imgUrl: 'assets/images/google.png',),),

              SizedBox(height: 16,),
              CommonElevatedButton.authButton(text: 'CONTNUE WITH APPLE',imgUrl: 'assets/images/apple.png'),
              SizedBox(height: 20),
              Container(child: Row( mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Do not have any an account?'),
                  SizedBox(width: 4,),
                  Text('Register here',style: TextStyle(color: Color(0xFF486AED)),)
                ],
              ),)
            ],
          ),
        ),
      ),)
    );
  }

}



