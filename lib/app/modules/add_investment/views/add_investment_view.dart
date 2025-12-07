import 'package:dotted_border/dotted_border.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/modules/add_investment/view_model/add_investment_controller.dart';
import 'package:expense_management_app/app/modules/investment/view_model/investment_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class AddInvestmentView extends GetView<AddInvestmentController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
     backgroundColor: Color(0xffF2F3F4),
     appBar: AppBar(
       backgroundColor: Colors.white,
       title: Text('Add Investment',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
       leading: CommonBackButton.backButton(onTap: (){
         Get.back(result:'back');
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
               ShowCalendar.calendar(
                   height: 140,
                   currentDate: controller.currentDate,
                   onDateSelected: (date ) {
                 controller.selectedDate = date;
                 print("Selected date : ${controller.selectedDate}");

               }),
               SizedBox(height: 10,),
               Text('Invest Title',style: TextStyle(color: Color(0xFFAFB3B8)),),
               SizedBox(height: 4,),
               Obx(()=> CommonInputField.inputField(controller: controller.investTitle, hint: 'Enter Title',focusNode: controller.investFocus,focusBorder: controller.incomeFieldFocusBorder.value),),
               SizedBox(height: 24,),
               Text('Amount',style: TextStyle(color: Color(0xFFAFB3B8))),
               SizedBox(height: 4,),
               Obx(()=>
                   CommonInputField.inputField(controller: controller.amount, hint: 'Enter Amount',suffixIcon: Icon(Icons.attach_money,color: Colors.grey,size: 18,),focusNode: controller.amountFocus,focusBorder: controller.amountFieldFocusBorder.value),
               ),
               SizedBox(height: 24,),
               Text('Profit',style: TextStyle(color: Color(0xFFAFB3B8))),
               SizedBox(height: 4,),
               Obx(()=>
                   CommonInputField.inputField(controller: controller.profit, hint: 'Enter Profit Amount',suffixIcon: Icon(Icons.attach_money,color: Colors.grey,size: 18,),focusNode: controller.profitFocus,focusBorder: controller.profitFieldFocusBorder.value),
               ),


               SizedBox(height: 24,),

               Text('Invest Category',style: TextStyle(color: Color(0xFFAFB3B8)),),
               SizedBox(height: 12,),
               Obx(()=>
                   Row(
                     children: [
                       GestureDetector(
                         onTap: () async {
                           controller.selectedIndex.value=0;
                           controller.selectedCategory?.value = (await showInputPopup())!;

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
                           controller.selectedCategory!.value='Bank';
                         },
                         child: Container(
                           padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                           decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(16),
                               color: controller.selectedIndex.value == 1 ?  Color(0xff264DF0) : Colors.white
                           ),
                           child: Text('Bank',style: TextStyle( color: controller.selectedIndex.value == 1 ? Colors.white : Colors.black,fontSize: 12),),
                         ),
                       ),
                       SizedBox(width: 16,),

                       GestureDetector(
                         onTap: (){
                           controller.selectedIndex.value = 2;
                           controller.selectedCategory!.value ='Business';
                         },
                         child: Container(
                           padding: EdgeInsets.symmetric(horizontal: 18,vertical: 16),
                           decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(16),
                               color: controller.selectedIndex.value == 2 ?  Color(0xff264DF0) : Colors.white
                           ),
                           child: Text('Business',style: TextStyle( color: controller.selectedIndex.value == 2 ? Colors.white : Colors.black,fontSize: 12),),
                         ),
                       ),
                       SizedBox(width: 16,),
                       controller.selectedCategory.isEmpty  || controller.selectedCategory == 'Bank' || controller.selectedCategory == 'Business' ? Container() : GestureDetector(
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

               // SizedBox(height: 12,),
               // Obx(()=>
               //     Container(
               //       alignment: Alignment.centerLeft,
               //
               //       child: Row(
               //         crossAxisAlignment: CrossAxisAlignment.center,
               //
               //         children: [
               //           Checkbox(value:controller.isMonthSalary.value,
               //               activeColor: Color(0xff264DF0),
               //               onChanged: (bool? value){
               //                 controller.isMonthSalary.value =value!;
               //                 print(controller.isMonthSalary.value);
               //               }),
               //           Text('Monthly Salary',style: TextStyle(color: Colors.grey),),
               //         ],
               //       ),),
               // ),

             ],
             ),
           ),


           // SizedBox(height: 64),
           CommonElevatedButton.btn(
               onPressed: (){
                 // Get.toNamed(Routes.HOME);
                 // controller.submitIcomeDeatils();
                 controller.submitInvestDeatils();


               }, text: 'ADD INVESTMENT',btnColor: Color(0xff264DF0)),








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