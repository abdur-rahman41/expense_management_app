import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/modules/onboarding/view_model/onboarding_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class OnboardingView extends GetView<OnboardingController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(title: Text('On boarding'),),
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 74),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [


            Container(
                height: 100,
                alignment: Alignment.center,
                child: Image.asset('assets/images/monex_logo.png',height: 150,width: 150,)),

            Obx(()=>
                Expanded(
                  child: Container(child: Image.asset('assets/images/${controller.selectedIndex.value==0  ? 'onboarding_first.png' : controller.selectedIndex.value==2 ? 'onboarding_second.png' : 'onboarding_third.png'}',width: 250,)),
                ),
            ),

            Obx(()=>
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(controller.selectedIndex.value == 0 ? 'Note Down Expenses': controller.selectedIndex.value  == 1 ? 'Simple Money Management' :'Easy to Track and Analyze',style: TextStyle(fontWeight: FontWeight.w700),),
                    SizedBox(height: 16,),
                    Text(controller.selectedIndex.value == 0  ? 'Daily note your expenses to ' : controller.selectedIndex.value ==1 ? 'Get your notification or alert ' : 'Tracking your expense help make sure'),
                    Text(controller.selectedIndex.value == 0 ? 'help manage money' : controller.selectedIndex.value == 1 ? 'When you do over the expense' : 'you don not over spend'),
                    SizedBox(height: 16,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(height: 4,width: 16,
                          decoration: BoxDecoration(
                            color: controller.selectedIndex.value == 0 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                            borderRadius: BorderRadius.circular(6)
                          ),
                         ),
                        SizedBox(width: 4,),
                        Container(height: 4,width: 16,
                         decoration: BoxDecoration(
                           color: controller.selectedIndex.value == 1 ?  Color(0xff264DF0): Color(0xFFEBEEF0),
                             borderRadius: BorderRadius.circular(6)
                         ),
                        ),
                        SizedBox(width: 4,),
                        Container(height: 4,width: 16,
                          decoration: BoxDecoration(
                            color: controller.selectedIndex.value == 2 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                              borderRadius: BorderRadius.circular(6)

                          ),
                          ),

                      ],
                    ),
                    SizedBox(height: 56,),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: CommonElevatedButton.btn(onPressed: (){

                        if(controller.selectedIndex.value == 0 )
                        {
                          controller.selectedIndex.value=1;
                        }
                        else if( controller.selectedIndex.value ==  1)
                        {
                          controller.selectedIndex.value=2;
                        }
                        else
                        {
                          Get.toNamed(Routes.LOGIN);
                        }

                      } ,text: "Let's go",btnColor: Color(0xff264DF0)),
                    ),
                  ],)
            ),





            // SizedBox(height: 62,),
            // Spacer(),



            // Spacer(),



          ],
        ),
      ),
    );
  }
}