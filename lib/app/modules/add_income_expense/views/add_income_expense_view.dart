
import 'package:dotted_border/dotted_border.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/overview_cart.dart';
import 'package:expense_management_app/app/modules/add_income_expense/view_model/add_icome_expense_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class AddIncomeExpenseView extends GetView<AddIncomeExpenseController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffF2F3F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Add',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back(result: 'back');
        }),
      ),
       body: SingleChildScrollView(
         child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
          Obx(()=>
              Container(
                height: 100,
                margin: EdgeInsets.symmetric(horizontal: 18,vertical: 12),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // GestureDetector(
                    //   onTap :(){
                    //     controller.selectedIndex.value = 0;
                    //   },
                    //   child: OverviewCart.overviewCart( color :controller.selectedIndex.value ==0 ? Color(0xff204AEF) : Colors.white,text: 'Total Salary'),
                    // ),
                    // SizedBox(width: 16,),
                    // GestureDetector(
                    //   onTap: (){
                    //     controller.selectedIndex.value=0;
                    //   },
                    //   child: DottedBorder(
                    //
                    //     options: RoundedRectDottedBorderOptions(
                    //       dashPattern: [4, 5],
                    //       strokeWidth: 2,
                    //       radius: Radius.circular(12),
                    //       color: controller.selectedIndex.value ==0 ? Color(0xff204AEF) : Colors.grey,
                    //       padding: EdgeInsets.all(0),
                    //     ),
                    //     child: Container(
                    //       height: 70,
                    //
                    //       padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(16),
                    //         color :controller.selectedIndex.value ==0 ? Color(0xff204AEF) : Color(0xffEEF0F1),
                    //       ),
                    //       child: Icon(Icons.add,color:Colors.grey,size: 20,),
                    //     ),
                    //   ),
                    // ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          controller.selectedIndex.value=0;
                          var result = await  Get.toNamed(Routes.ADD_INCOME);
                          if(result =='back')
                            {
                              controller.fetchEntries();
                            }
                        },
                        child: Container(
                          height: 70,
                          // width: 120,
                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color :controller.selectedIndex.value ==0 ? Color(0xff204AEF) : Colors.white,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image.asset('assets/images/overview.png',height: 25,width: 25,),
                              Icon(Icons.account_balance_wallet,size: 25,color: controller.selectedIndex.value == 0 ? Colors.white : Colors.black,),
                              SizedBox(height: 4,),
                              Text('Add Income',style: TextStyle(fontSize: 10,color: controller.selectedIndex.value == 0 ? Colors.white : Colors.black),)

                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 14,),
                    Expanded(child: GestureDetector(
                      onTap: () async {
                        controller.selectedIndex.value=1;
                       var result = await Get.toNamed(Routes.ADD_EXPENSE);
                       print("outcome : ${result}");
                        if(result =='back')
                        {
                          controller.fetchEntries();
                        }
                      },
                      child: Container(
                        height: 70,
                        // width: 120,
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color :controller.selectedIndex.value ==1 ? Color(0xff204AEF) : Colors.white,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image.asset('assets/images/overview.png',height: 25,width: 25,),
                            Icon(Icons.account_balance_wallet,size: 25,color: controller.selectedIndex.value == 1 ? Colors.white : Colors.black,),
                            SizedBox(height: 4,),
                            Text('Add Expense',style: TextStyle(fontSize: 10,color: controller.selectedIndex.value == 1 ? Colors.white : Colors.black),)

                          ],
                        ),
                      ),
                    ) ),
                    SizedBox(width: 14,),
                    Expanded(child: GestureDetector(
                      onTap: () async {
                        controller.selectedIndex.value=2;
                        var result = await Get.toNamed(Routes.ADD_BUDGET);
                        if(result =='back')
                        {
                          controller.fetchEntries();
                        }
                      },
                      child: Container(
                        height: 70,
                        // width: 120,
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color :controller.selectedIndex.value ==2 ? Color(0xff204AEF) : Colors.white,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image.asset('assets/images/overview.png',height: 25,width: 25,),
                            Icon(Icons.account_balance_wallet,size: 25,color: controller.selectedIndex.value == 2 ? Colors.white : Colors.black,),
                            SizedBox(height: 4,),
                            Text('Add Budget',style: TextStyle(fontSize: 10,color: controller.selectedIndex.value == 2 ? Colors.white : Colors.black),)

                          ],
                        ),
                      ),
                    ) ),


         
                  ],
                ),
              ),
          ),
         
         
          Container(
          
            decoration: BoxDecoration(
                color: Color(0xffFAFAFB),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                )
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 16),
              child: Column(
          
                children: [
          
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(child: Text('Latest Entries',style: TextStyle(fontWeight: FontWeight.w600),),),
                      Container(
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xffEBEDEF),
                            ),
                            borderRadius: BorderRadius.circular(6)
          
                        ),
                        child: Icon(Icons.more_horiz_rounded),)
                    ],
                  ),
                  SizedBox(height: 24,),

                  Obx(()=>
                  controller.transactionList.isEmpty ? Container(child: Center(child: Text("No data found"),)) : ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    itemCount:controller.transactionList.length,
                    itemBuilder: (context, index) {
                      var transactionItem = controller.transactionList[index];

                      return OverviewCart.overviewEntryCart(title: transactionItem.title,date: transactionItem.selectedDate,payment: transactionItem.payment,type:transactionItem.type );
                    },
                  ),
                  ),
                  // ListView.builder(
                  //   itemCount: 30,
                  //   physics: NeverScrollableScrollPhysics(),
                  //   shrinkWrap: true,
                  //   itemBuilder: (context, index) {
                  //     return OverviewCart.overviewEntryCart();
                  //   },
                  // ),
                ],
              ),
            ),
          )
         
         
               ],
             ),
       ),
    );
  }

}

