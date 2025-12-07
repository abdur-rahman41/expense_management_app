
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';

import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../view_model/set_remainders_controllers.dart';

class SetRemaindersView extends GetView<SetRemaindersController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        backgroundColor: Color(0xFFF5F6F7),

      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Set Remainders',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),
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
                      Text('Select Bill',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                      SizedBox(height: 4,),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 2),
                        height: 45,
                        child: Obx(() => DropdownButtonFormField<String>(
                          hint: Text('Select one', style: TextStyle(fontSize: 12)),
                          value: controller.billItems.contains(controller.selectedBill.value)
                              ? controller.selectedBill.value
                              : null,
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: Colors.grey),
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: Colors.grey, width: 0),
                            ),
                          ),
                          icon: Icon(Icons.arrow_drop_down),
                          style: TextStyle(color: Colors.black, fontSize: 16),
                          isExpanded: true,
                          items: controller.billItems
                              .map((item) => DropdownMenuItem<String>(
                            value: item,
                            child: Text(item, style: TextStyle(fontSize: 12)),
                          ))
                              .toList(),
                          onChanged: (newValue) {
                            controller.selectedBill.value = newValue!;
                          },
                        )),
                      ),

                      SizedBox(height: 16,),
                      Text('Amount',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                      SizedBox(height: 4,),
                      Obx(()=> CommonInputField.inputField(controller: controller.amountController, hint: 'amount ',suffixIcon: Icon(Icons.attach_money,size: 18,),focusBorder: controller.amountFieldFocusBorder.value,focusNode: controller.amountFocus),),

                      SizedBox(height: 16,),
                      Text('Frequency',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                      SizedBox(height: 4,),
                      Container(

                        padding: EdgeInsets.symmetric(horizontal: 2),
                        height: 45,
                        child: Obx(()=>
                            DropdownButtonFormField<String>(
                              hint: Text('Select one',style: TextStyle(fontSize: 12),),
                              value: controller.selectedFrequency?.value,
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
                              items: controller.frequencyItems.map((String item) {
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
                                controller.selectedFrequency?.value = newValue!;
                              },
                            )
                        ),
                      ),
                      SizedBox(height: 16,),
                      Text('Remainder Date',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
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

                    ],
                  ),
                ),
                CommonElevatedButton.btn(onPressed: (){
                  controller.submitRemainderDeatils();
                }, text: "SET REMAINDER",btnColor: Color(0xff264DF0))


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

void openBottomSheet(SetRemaindersController controller) async {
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

