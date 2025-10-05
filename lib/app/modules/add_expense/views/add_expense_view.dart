
import 'package:dotted_border/dotted_border.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/modules/add_expense/view_model/add_expense_controller.dart';
import 'package:expense_management_app/app/modules/add_income/view_model/add_income_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class AddExpenseView extends GetView<AddExpenseController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffF2F3F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Add Expense',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back();
        }),
      ),
      body: Container(
        padding: EdgeInsets.only(left: 16,right: 16,bottom: 64,top: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                children: [
                  ShowCalendar.calendar(
                      height: 140,
                      currentDate: controller.currentDate, onDateSelected: (date ) {
                    controller.selectedDate = date;
                    print("Selected date : ${controller.selectedDate}");
              
                  }),
                  SizedBox(height: 10,),
                  Text('Expense Title',style: TextStyle(color: Color(0xFFAFB3B8)),),
                  SizedBox(height: 4,),

                  Obx(()=>
                      CommonInputField.inputField(controller: controller.expenseTitle, hint: 'Enter title',focusNode: controller.expenseFocus,focusBorder: controller.expenseFieldFocusBorder.value),
                  ),
                  SizedBox(height: 24,),
                  Text('Amount',style: TextStyle(color: Color(0xFFAFB3B8))),
                  SizedBox(height: 4,),
                 Obx(()=>
                     CommonInputField.inputField(controller: controller.amount, hint: 'Enter amount',suffixIcon: Icon(Icons.attach_money,color: Colors.grey,size: 18,),focusNode: controller.amountFocus,focusBorder: controller.amountFieldFocusBorder.value),
                 ),
              
                  SizedBox(height: 24,),
                  Text('Expense Category',style: TextStyle(color: Color(0xFFAFB3B8)),),
                  SizedBox(height: 12,),
                  Obx(()=>
                      Row(
                        children: [
                          GestureDetector(
                            onTap: (){
                              controller.selectedIndex.value=0;
                            },
                            child: DottedBorder(
                              options: RoundedRectDottedBorderOptions(
                                dashPattern: [4, 4],
                                strokeWidth: 1.5,
                                radius: Radius.circular(8),
                                color: controller.selectedIndex.value == 0 ? Color(0xff264DF0) : Colors.grey,
                                padding: EdgeInsets.all(12),
                              ),
                              child: Container(
                                height: 24,
                                width: 24,
                                decoration: BoxDecoration(
                                  // color: controller.selectedIndex.value == 0 ? Color(0xff264DF0): Color(0xffF2F3F4)
                                ),
                                // padding: EdgeInsets.symmetric(horizontal: 4,vertical: 4),
                                child: Icon(Icons.remove,size: 18,color: Colors.grey,),
                              ),
                            ),
                          ),
                          SizedBox(width: 16,),
                          GestureDetector(
                            onTap: (){
                              controller.selectedIndex.value =1;
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: controller.selectedIndex.value == 1 ?  Color(0xff264DF0) : Colors.white
                              ),
                              child: Text('Health',style: TextStyle( color: controller.selectedIndex.value == 1 ? Colors.white : Colors.black,fontSize: 12),),
                            ),
                          ),
                          SizedBox(width: 16,),
                          GestureDetector(
                            onTap: (){
                              controller.selectedIndex.value = 2;
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 18,vertical: 16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: controller.selectedIndex.value == 2 ?  Color(0xff264DF0) : Colors.white
                              ),
                              child: Text('Grocery',style: TextStyle( color: controller.selectedIndex.value == 2 ? Colors.white : Colors.black,fontSize: 12),),
                            ),
                          ),
              
                        ],
                      ),
                  ),
                ],
              ),
            ),

            CommonElevatedButton.btn(
                onPressed: (){
                  // Get.toNamed(Routes.HOME);
                  controller.submitExpenseDeatils();


                }, text: 'ADD EXPENSE',btnColor: Color(0xff264DF0)),








          ],

        ),
      ),
    );
  }

}