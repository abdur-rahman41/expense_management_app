
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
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
      ),
        body: Container(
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
                    CommonInputField.inputField(controller: controller.goalTitleController, hint: 'Goal '),
                    SizedBox(height: 16,),
                    Text('Amount',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                    SizedBox(height: 4,),
                    CommonInputField.inputField(controller: controller.amountController, hint: 'amount ',suffixIcon: Icon(Icons.attach_money),),
                    SizedBox(height: 16,),
                    Text('Frequency',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                    SizedBox(height: 4,),
                    Container(

                      padding: EdgeInsets.symmetric(horizontal: 2),
                      height: 45,
                      child: Obx(()=>
                          DropdownButtonFormField<String>(
                            hint: Text('Select one',style: TextStyle(fontSize: 12),),
                            value: controller.selectedValue?.value,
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
                              controller.selectedValue?.value = newValue!;
                            },
                          )
                      ),
                    ),
                    SizedBox(height: 16,),
                    Text('Date',style: TextStyle(fontSize: 12,color: Color(0xffB9BDC1)),),
                    SizedBox(height: 4,),
                    Container(
                      height: 45,

                      child: TextFormField(
                        controller: controller.dateController,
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
                          DateTime? pickedDate =  (await openCalendarBottomSheet())!;
                          if (pickedDate != null) {

                            controller.selectedDate = pickedDate;

                            controller.dateController.text = DateFormat("dd/MM/yyyy").format(pickedDate);
                          }

                        },
                      ),
                    ),
                    SizedBox(height: 16,),

                  ],
                ),
              ),
              CommonElevatedButton.btn(onPressed: (){}, text: "SET REMAINDER",btnColor: Color(0xff264DF0))


            ],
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