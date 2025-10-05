import 'package:expense_management_app/app/modules/splash/view_model/splash_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class SplashView extends GetView<SplashController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    controller.initiate();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Container(
            alignment: Alignment.center,
              child: Image.asset('assets/images/splash.png')),
          GestureDetector(
                  onTap: (){
                    // Get.toNamed(Routes.ONBOARDING);
                  },
                  child: Text('monex',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700),)),

      ],),
    );
  }

}
