
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/savings_cart.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/modules/your_goal/view_model/your_goal_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class YourGoalView extends GetView<YourGoalController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Your Goals',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),
        leading: CommonBackButton.backButton(onTap: (){Get.back();}
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 16),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('All Goals',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w700),),
                SizedBox(height: 20,),
                Obx(()=>
                    ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.totalGoalList.length,
                      itemBuilder: (context, index) {
                        var savings = controller.totalGoalList[index];
                        print("Saving amt : ${savings.savingsAmount}");
                        return SavingsCart.savingsCart(

                            title:savings.title??'bike',
                            targetAmt: savings.targetAmount??'600',
                            savingAmt: savings.savingsAmount??'00'
                        );
                      },
                    ),
                ),
                // ListView.builder(
                //   itemCount: 50,
                //   physics: NeverScrollableScrollPhysics(),
                //   shrinkWrap: true,
                //   itemBuilder: (context, index) {
                //     return Obx(() => SavingsCart.savingsCart(
                //
                //       title: 'New Bike',
                //       targetAmt: '600',
                //       savingAmt: '300'
                //     ));
                //   },
                // ),

              ],
          ),
        ),
      )
    );
  }

}