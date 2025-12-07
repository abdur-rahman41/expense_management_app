
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/modules/add_debt/view_model/add_debt_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';

import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


class AddDebtView extends GetView<AddDebtController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        backgroundColor: Color(0xFFF5F6F7),

        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Add Debt',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),
          leading: CommonBackButton.backButton(onTap: (){Get.back(result: 'back');}
          ),

        ),
        body: GestureDetector(
          onTap: (){
            // openBottomSheet(controller);
          },
          child: Container(
            padding: EdgeInsets.only(left: 16,right: 16,bottom: 40,top: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView(
                    children: [

                      Text('Debt Title',style: TextStyle(color: Color(0xFFAFB3B8)),),
                      SizedBox(height: 4,),
                      Obx(()=> CommonInputField.inputField(controller: controller.debtTitle, hint: 'Enter title',focusNode: controller.incomeFocus,focusBorder: controller.incomeFieldFocusBorder.value),),

                      SizedBox(height: 16,),
                      Text('Amount',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                      SizedBox(height: 4,),
                      Obx(()=> CommonInputField.inputField(controller: controller.amountController, hint: 'amount ',suffixIcon: Icon(Icons.attach_money,size: 18,),focusBorder: controller.amountFieldFocusBorder.value,focusNode: controller.amountFocus),),
                      SizedBox(height: 16,),
                      Text('Debt Date',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                      SizedBox(height: 4,),
                      Container(
                        height: 45,

                        child: TextFormField(
                          controller: controller.remainderDateController,
                          readOnly: true,
                          decoration: InputDecoration(
                            hint: Text("Select Date"),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: Colors.grey)

                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: Colors.grey),


                            ),

                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          onTap: () async {
                            DateTime? pickedDate =  (await openCalendar())!;
                            if (pickedDate != null) {

                              controller.remainderDate = pickedDate;

                              controller.remainderDateController.text = DateFormat("dd/MM/yyyy").format(pickedDate);
                            }

                          },
                        ),
                      ),
                      SizedBox(height: 16,),
                      Text('Due Date',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                      SizedBox(height: 4,),
                      Container(
                        height: 45,

                        child: TextFormField(
                          controller: controller.dueDateController,
                          readOnly: true,
                          decoration: InputDecoration(
                            hint: Text("Select Date"),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: Colors.grey)

                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: Colors.grey),


                            ),

                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          onTap: () async {
                            DateTime? pickedDate =  (await openCalendar())!;
                            if (pickedDate != null) {

                              controller.dueDate = pickedDate;

                              controller.dueDateController.text = DateFormat("dd/MM/yyyy").format(pickedDate);
                            }

                          },
                        ),
                      ),
                      SizedBox(height: 24,),
                      Text('Description',style: TextStyle(color: Color(0xFFAFB3B8)),),
                      SizedBox(height: 4,),
                      Obx(()=> CommonInputField.inputField(controller: controller.descriptionController, hint: 'Enter description',focusNode: controller.descriptionFocus,focusBorder: controller.descriptionFieldFocusBorder.value,maxLine: 30),),



                    ],
                  ),
                ),
                CommonElevatedButton.btn(onPressed: (){
                  controller.submitDebtDeatils();
                }, text: "ADD DEBT",btnColor: Color(0xff264DF0))


              ],
            ),
          ),
        )
    );
  }

}







Future<DateTime?> openCalendarBottomSheet() async {
  DateTime selectedDate = DateTime.now();

  var pickedDate = await Get.bottomSheet<DateTime>(
    Container(
      padding: const EdgeInsets.all(16),
      // margin: EdgeInsets.only(bottom: 300,top: 300),
      height: MediaQuery.of(Get.context!).size.height * 0.65,
      width: 350,
      decoration: const BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [


          ShowCalendar.calendar(
              height: 250,
              currentDate: selectedDate,
              onDateSelected: (date ) {
                selectedDate = date;
                print("Selected datee ${selectedDate}");
              },weekFormat: false),

          const SizedBox(height: 20),

        ],
      ),
    ),
    isScrollControlled: true,
  );

  return selectedDate;
}

void openBottomSheet(AddDebtController controller) async {
  TextEditingController titleController = TextEditingController();


  Map<String,String>billTitle={};
  double totalAmount=0;

  await Get.bottomSheet(
    Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      height: MediaQuery.of(Get.context!).size.height * 0.30,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Container(
            alignment: Alignment.center,
            child:  Text(
              "Add New Bill",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          const SizedBox(height: 20),
          Text('Bill title',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
          SizedBox(height: 4,),
          CommonInputField.inputField(controller: titleController, hint: 'Type your bill'),





          const SizedBox(height: 20),

          Container(
            alignment: Alignment.center,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff264DF0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {



                billTitle['billTitle']=titleController.text;
                controller.submitBill(billTitle);
                if (titleController.text.trim().isEmpty) {
                  ErrorMessage.error('Please enter bill title');
                  return;
                }


                FocusScope.of(Get.context!).unfocus();
                Get.back();

              },
              child: const Text(
                "ADD",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    ),
    isScrollControlled: true,
  );
}


openCalendar() async {
  DateTime selectedDate = DateTime.now();
  await Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 320,
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Select Date",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ShowCalendar.calendar(
                height: 250,
                currentDate: selectedDate,
                onDateSelected: (date) {
                  selectedDate = date;
                  print("Selected date: $selectedDate");
                  Get.back();
                },
                weekFormat: false,
              ),
            ),
          ],
        ),
      ),
    ),
  );
  return selectedDate;

}

