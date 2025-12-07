
import 'package:dotted_border/dotted_border.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/overview_cart.dart';
import 'package:expense_management_app/app/modules/add_income_expense/view_model/add_icome_expense_controller.dart';
import 'package:expense_management_app/app/modules/entries/view_model/entries_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class EntriesView extends GetView<EntriesController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffF2F3F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Entries',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back();
        }),
      ),
      body: Container(
        child: ListView(

          children: [
            // Obx(()=>
            //     Container(
            //       height: 130,
            //       margin: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //         children: [
            //           // GestureDetector(
            //           //   onTap :(){
            //           //     controller.selectedIndex.value = 0;
            //           //   },
            //           //   child: OverviewCart.overviewCart( color :controller.selectedIndex.value ==0 ? Color(0xff204AEF) : Colors.white,text: 'Total Salary'),
            //           // ),
            //           // SizedBox(width: 16,),
            //           GestureDetector(
            //             onTap: (){
            //               controller.selectedIndex.value=0;
            //             },
            //             child: DottedBorder(
            //
            //               options: RoundedRectDottedBorderOptions(
            //                 dashPattern: [4, 5],
            //                 strokeWidth: 2,
            //                 radius: Radius.circular(16),
            //                 color: controller.selectedIndex.value ==0 ? Color(0xff204AEF) : Colors.grey,
            //                 padding: EdgeInsets.all(0),
            //               ),
            //               child: Container(
            //                 height: 70,
            //
            //                 padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
            //                 decoration: BoxDecoration(
            //                   borderRadius: BorderRadius.circular(16),
            //                   color :controller.selectedIndex.value ==0 ? Color(0xff204AEF) : Color(0xffEEF0F1),
            //                 ),
            //                 child: Icon(Icons.add,color:Colors.grey,size: 20,),
            //               ),
            //             ),
            //           ),
            //           GestureDetector(
            //             onTap: (){
            //               controller.selectedIndex.value=1;
            //               Get.toNamed(Routes.ADD_INCOME);
            //             },
            //             child: Container(
            //               height: 70,
            //               width: 120,
            //               padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
            //               decoration: BoxDecoration(
            //                 borderRadius: BorderRadius.circular(16),
            //                 color :controller.selectedIndex.value ==1 ? Color(0xff204AEF) : Colors.white,
            //               ),
            //               child: Column(
            //                 mainAxisAlignment: MainAxisAlignment.start,
            //                 crossAxisAlignment: CrossAxisAlignment.start,
            //                 children: [
            //                   Image.asset('assets/images/overview.png',height: 25,width: 25,),
            //                   SizedBox(height: 4,),
            //                   Text('Add Income',style: TextStyle(fontSize: 10),)
            //
            //                 ],
            //               ),
            //             ),
            //           ),
            //           GestureDetector(
            //             onTap: (){
            //               controller.selectedIndex.value=2;
            //               Get.toNamed(Routes.ADD_EXPENSE);
            //             },
            //             child: Container(
            //               height: 70,
            //               width: 120,
            //               padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
            //               decoration: BoxDecoration(
            //                 borderRadius: BorderRadius.circular(16),
            //                 color :controller.selectedIndex.value ==2 ? Color(0xff204AEF) : Colors.white,
            //               ),
            //               child: Column(
            //                 mainAxisAlignment: MainAxisAlignment.start,
            //                 crossAxisAlignment: CrossAxisAlignment.start,
            //                 children: [
            //                   Image.asset('assets/images/overview.png',height: 25,width: 25,),
            //                   SizedBox(height: 4,),
            //                   Text('Add Expense',style: TextStyle(fontSize: 10),)
            //
            //                 ],
            //               ),
            //             ),
            //           )
            //
            //         ],
            //       ),
            //     ),
            // ),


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
                    // Expanded(
                    //
                    //   child: ListView.builder(
                    //     itemCount: 3, // number of items
                    //     itemBuilder: (context, index) {
                    //       return OverviewCart.overviewEntryCart();
                    //     },
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }

}

