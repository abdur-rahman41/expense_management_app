import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/debt_cart.dart';
import 'package:expense_management_app/app/modules/debt/view_model/debt_controller.dart';
import 'package:expense_management_app/app/modules/debt_details/view_model/debt_details_controller.dart';
import 'package:expense_management_app/app/modules/overview/views/overview_view.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class DebtView extends GetView<DebtController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        backgroundColor: Color(0xffF2F3F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Debt',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back(result: 'back');
        }),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16,vertical:8),
          child: Column(
            children: [
              Row(
                children: [
                  Obx(()=>Expanded(child: CommonElevatedButton.btn(
                      btnColor: controller.selectedTab.value == 0 ? Color(0xff204AEF) : Colors.white,
                      onPressed: (){
                        controller.selectedTab.value=0;
                      }, text: 'Active',textColor: controller.selectedTab.value == 0 ? Colors.white : Colors.black)),),
                  SizedBox(width: 8,),
                 Obx(()=> Expanded(child: CommonElevatedButton.btn(
                      btnColor: controller.selectedTab.value == 1 ?  Color(0xff204AEF) : Colors.white ,
                     onPressed: (){
                       controller.selectedTab.value=1;
                     }, text: 'Paid',textColor: controller.selectedTab.value == 1 ? Colors.white : Colors.black )),)

                ],
              ),
              SizedBox(height: 25,),
              // Obx(() => Card(
              //   elevation: 3,
              //   color: const Color(0xff264DF0),
              //   shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(16)),
              //   child: Padding(
              //     padding: const EdgeInsets.all(16.0),
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         const Text(
              //           "Total Debt:",
              //           style: TextStyle(
              //               fontSize: 18, fontWeight:FontWeight.w300,color:Colors.white),
              //         ),
              //         Text(
              //           // "৳${controller.totalDonation.value.toStringAsFixed(2)}"
              //            "2000.00"
              //           ,
              //           style: const TextStyle(
              //               fontSize: 18,
              //               fontWeight: FontWeight.bold,
              //               color:   Colors.white),
              //         ),
              //       ],
              //     ),
              //   ),
              // )),
              Obx(()=>controller.selectedTab.value == 1 ? Container() : Card(
                elevation: 3,
                color: const Color(0xff264DF0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Remaining Debt:",
                        style: TextStyle(
                            fontSize: 18, fontWeight:FontWeight.w300,color:Colors.white),
                      ),
                      Text(
                        "৳${controller.totalDebtAmt.value.toStringAsFixed(2)}"
                        ,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color:   Colors.white),
                      ),
                    ],
                  ),
                ),
              ),),
              SizedBox(height: 10,),
              Obx(()=>ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(vertical: 14),

                itemCount: controller.selectedTab.value == 0 ? controller.unPaidDebtList.length : controller.paidDebtList.length,
                itemBuilder: (context, index) {
                   var debt = controller.selectedTab.value == 0 ? controller.unPaidDebtList[index] : controller.paidDebtList[index];
                   var length = controller.selectedTab.value == 0 ? controller.unPaidDebtList.length : controller.paidDebtList.length;
                  return length == 0  ? Container(child: Text("No Data Found"),) : Container(
                    margin: EdgeInsets.only(bottom: 16),
                    child: GestureDetector(
                      onTap: () async {
                       var result = await Get.toNamed(Routes.DEBT_DETAILS,arguments: [debt,controller.selectedTab.value==0 ? false : true]);
                       if(result == 'back')
                         {
                           controller.totalDebtAmt.value=0;
                           controller.fetchDebtList();
                         }
                      },
                      child: DebtCardWidget.debtCard(
                        isPaid: controller.selectedTab.value == 0 ? false : true,
                        title: debt.debtTitle??'',
                        fineAmount: '৳${debt.amount}',
                        violationDate: debt.dueDate??'',
                        issueDate: debt.debtDate ?? '22.3.2025',
                        reason: debt.description ?? 'Exceeded 2-hour parking limit',
                      ),
                    ),
                  );

                },
              )),

            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        margin: EdgeInsets.only(left: 70,right: 32),
        // padding: EdgeInsets.only(left: 60,right: 32),
        height: 50,
        child: CommonElevatedButton.btn(
            btnColor: Color(0xFF486AED),
            onPressed: () async {

         var result = await Get.toNamed(Routes.ADD_DEBT);
         if( result =='back')
           {
             controller.fetchDebtList();
           }
        }, text: "Add debt"),)
    );
  }

}






