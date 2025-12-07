import 'package:dotted_border/dotted_border.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/modules/add_budget/view_model/add_budget_controller.dart';
import 'package:expense_management_app/app/modules/add_expense/views/add_expense_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class AddBudgetView extends GetView<AddBudgetController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Add Budget',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back(result: 'back');
        }),
      ),
      body: Container(
        padding: EdgeInsets.only(left: 16,right:16,bottom: 64,top:8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(children: [

                Text('Budget Category',style: TextStyle(color: Color(0xFFAFB3B8)),),
                SizedBox(height: 4,),
                Container(

                  padding: EdgeInsets.symmetric(horizontal: 2),
                  height: 45,
                  child: Obx(()=>
                      DropdownButtonFormField<String>(
                        hint: Text('Category options',style: TextStyle(fontSize: 12),),
                        value: controller.selectedBudgetCategory?.value,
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
                        items: controller.budgetCategoryList.map((String item) {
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
                          controller.selectedBudgetCategory!.value = newValue;
                        },
                      )
                  ),
                ),
                SizedBox(height: 24,),
                Text('Amount',style: TextStyle(color: Color(0xFFAFB3B8))),
                SizedBox(height: 4,),
                Obx(()=>
                    CommonInputField.inputField(controller: controller.amountController, hint: 'Enter amount',suffixIcon: Icon(Icons.attach_money,color: Colors.grey,size: 18,),focusNode: controller.amountFocus,focusBorder: controller.amountFieldFocusBorder.value),
                ),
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
                Text('Description',style: TextStyle(color: Color(0xFFAFB3B8)),),
                SizedBox(height: 4,),
                Obx(()=> CommonInputField.inputField(controller: controller.descriptionController, hint: 'Enter description',focusNode: controller.descriptionFocus,focusBorder: controller.descriptionFieldFocusBorder.value,maxLine: 30),),



              ],
              ),
            ),


            // SizedBox(height: 64),
            CommonElevatedButton.btn(
                onPressed: (){
                  // Get.toNamed(Routes.HOME);
                  controller.submitBudgetDeatils();


                }, text: 'ADD BUDGET',btnColor: Color(0xff264DF0)),








          ],

        ),
      ),
    );
  }

}