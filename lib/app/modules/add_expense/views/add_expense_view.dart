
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
import 'package:flutter_simple_calculator/flutter_simple_calculator.dart';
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
          Get.back(result: 'back');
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
                  Obx(() => CommonInputField.inputField(
                    controller: controller.amount,
                    hint: 'Enter amount',
                    suffixIcon: GestureDetector(
                      onTap: () {
                        Get.dialog(
                          Dialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('Calculate here',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Color(0xff264DF0),
                                      )),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    height: 300,
                                    child: SimpleCalculator(
                                      hideExpression: false,
                                      onChanged: (key, value, expression) {
                                        print('$key\t$value\t$expression');
                                        controller.amount.text = value!.toStringAsFixed(2);
                                      },
                                      theme: const CalculatorThemeData(
                                        borderColor: Colors.transparent,
                                        displayColor: Colors.white,
                                        displayStyle: TextStyle(
                                            fontSize: 24, color: Color(0xff264DF0), fontWeight: FontWeight.w600),
                                        expressionColor: Colors.white,
                                        operatorColor: Color(0xff264DF0),
                                        commandColor: Color(0xffF2F3F4),
                                        numColor: Colors.white,
                                        operatorStyle: TextStyle(color: Colors.white, fontSize: 20),
                                        commandStyle: TextStyle(color: Colors.black, fontSize: 16),
                                        numStyle: TextStyle(color: Colors.black, fontSize: 18),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xff264DF0),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      minimumSize: const Size(120, 40),
                                    ),
                                    onPressed: () => Get.back(),
                                    child: const Text('Done',
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      child: Icon(Icons.calculate, color: Colors.grey, size: 18),
                    ),
                    focusNode: controller.amountFocus,
                    focusBorder: controller.amountFieldFocusBorder.value,
                  )),
                  SizedBox(height: 24,),
                  Text('Payment',style: TextStyle(color: Color(0xFFAFB3B8))),
                  SizedBox(height: 4,),
                  Container(

                    padding: EdgeInsets.symmetric(horizontal: 2),
                    height: 45,
                    child: Obx(()=>
                        DropdownButtonFormField<String>(
                          hint: Text('Payment options',style: TextStyle(fontSize: 12),),
                          value: controller.selectedPayment?.value,
                          decoration: InputDecoration(

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: Colors.grey), // border when not focused
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: Colors.grey, width: 0), // border when focused
                            ),

                          ),
                          icon: Icon(Icons.arrow_drop_down),
                          style: TextStyle(color: Colors.black, fontSize: 16),
                          isExpanded: true,

                          // Dropdown items
                          items: controller.items.map((String item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child:Column(
                                // mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item,style: TextStyle(fontSize: 12),),
                                      // controller.selectedValue != null ? Icon(Icons.check_circle) : Container()

                                    ],

                                  ),

                                  // Divider(thickness: 1,),
                                ],
                              ),
                            );
                          }).toList(),

                          // When item is selected
                          onChanged: (String? newValue) {
                            controller.selectedPayment?.value = newValue!;
                          },
                        )
                    ),
                  ),
              
                  SizedBox(height: 24,),
                  Text('Expense Category',style: TextStyle(color: Color(0xFFAFB3B8)),),
                  SizedBox(height: 12,),
                  Obx(()=>
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              controller.selectedIndex.value=0;
                               controller.selectedCategory.value = (await showInputPopup())!;
                               print("return ${controller.selectedCategory}");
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
                                child: Icon(Icons.add,size: 18,color: Colors.grey,),
                              ),
                            ),
                          ),
                          SizedBox(width: 16,),
                          GestureDetector(
                            onTap: (){
                              controller.selectedIndex.value =1;
                              controller.selectedCategory.value= 'Health';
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
                              controller.selectedCategory.value= 'Grocery';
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
                          SizedBox(width: 16,),
                          controller.selectedCategory.isEmpty  || controller.selectedCategory == 'Health' || controller.selectedCategory == 'Grocery' ? Container() : GestureDetector(
                            onTap: (){
                              // controller.selectedIndex.value = 2;
                              // controller.selectedCategory='Rewards';
                              print('Selected ${controller.selectedCategory.isEmpty}');
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 18,vertical: 16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color:  controller.selectedCategory != '' || controller.selectedCategory != 'Salary' || controller.selectedCategory != 'Rewards' ?  Color(0xff264DF0) : Colors.white
                              ),
                              child: Text(controller.selectedCategory.value,style: TextStyle( color:   controller.selectedCategory != '' || controller.selectedCategory != 'Salary' || controller.selectedCategory != 'Rewards' ? Colors.white : Colors.black,fontSize: 12),),
                            ),
                          ) ,
              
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




Future<String?> showInputPopup()async {
  final TextEditingController textController = TextEditingController();

  return await Get.defaultDialog<String>(
    title: "Add Category",
    titleStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    content: Column(
      children: [
        Container(
          height: 60,
          child: TextFormField(
            controller: textController,
            decoration: InputDecoration(
              hintText: 'Type category',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        CommonElevatedButton.btn(onPressed: (){
          final text = textController.text.trim();
          if (text.isNotEmpty) {
            Get.back(result: text); // return text and close popup
          } else {
            Get.snackbar('Error', 'Please enter some text');
          }
        }, text:'SUBMIT',btnColor: Color(0xff264DF0)),

      ],
    ),
    radius: 12,
  );


}