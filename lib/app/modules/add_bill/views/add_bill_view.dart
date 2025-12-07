import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/bill_cart.dart';
import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/common_widgets/input_field.dart';
import 'package:expense_management_app/app/modules/add_bill/view_model/add_bill_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class AddBillView extends GetView<AddBillController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
     backgroundColor: Colors.white,
     appBar: AppBar(
       backgroundColor: Colors.white,
       title: Text(
         'Bills',
         style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
       ),
       leading: CommonBackButton.backButton(
         onTap: () => Get.back(result: 'back'),
       ),
       actions: [
         GestureDetector(
           onTap: () {
             openBottomSheet(controller);
           },
           child: Container(
             margin: EdgeInsets.only(right: 16),
             decoration: BoxDecoration(
               color: Color(0xff264DF0), // attractive blue
               shape: BoxShape.circle,
               boxShadow: [
                 BoxShadow(
                   color: Colors.black.withOpacity(0.2),
                   blurRadius: 6,
                   offset: Offset(0, 3),
                 ),
               ],
             ),
             padding: EdgeInsets.all(8),
             child: Icon(
               Icons.add,
               color: Colors.white,
               size: 28,
             ),
           ),
         ),
       ],
     ),


     body: SingleChildScrollView(
       child: Container(

         child: Obx(()=> controller.billList.isEmpty ? Center(
           child: Container(
             alignment: Alignment.center,
             child: Text("No data found"),),
         ) : Container(
             padding: EdgeInsets.symmetric(horizontal: 20,vertical: 16),
             child:  ListView.builder(
                 physics: NeverScrollableScrollPhysics(),
                 shrinkWrap: true,
                 itemCount: controller.billList.length,
                 itemBuilder: (context,index){
                   var billItem = controller.billList[index];
                    print(" is delete enable :${controller.deleteEnable}");
                   return Container(
                     margin: EdgeInsets.symmetric(vertical: 6),
                     padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                     decoration: BoxDecoration(
                       color: Colors.white,
                       borderRadius: BorderRadius.circular(16),
                       boxShadow: [
                         BoxShadow(
                           color: Colors.black.withOpacity(0.10),
                           blurRadius: 8,
                           offset: Offset(0, 2),
                         ),
                       ],
                     ),
                     child: Row(
                       children: [
                         // Bill title
                         Expanded(
                           child: Text(
                             "${billItem["billTitle"]}",
                             style: TextStyle(
                               fontSize: 16,
                               fontWeight: FontWeight.w600,
                               color: Color(0xff1F1F39), // dark blue-gray
                             ),
                           ),
                         ),

                         // Edit button
                         GestureDetector(
                           onTap: () {
                             showUpdateBillDialog(billItem["id"], billItem["billTitle"], controller);
                           },
                           child: Container(
                             margin: EdgeInsets.only(right: 12),
                             padding: EdgeInsets.all(8),
                             decoration: BoxDecoration(
                               color: Color(0xffE1E9FF), // soft blue
                               borderRadius: BorderRadius.circular(12),
                             ),
                             child: Icon(
                               Icons.edit,
                               color: Color(0xff264DF0),
                               size: 20,
                             ),
                           ),
                         ),

                         // Delete button
                         GestureDetector(
                           onTap: () {
                             Get.defaultDialog(
                               title: "Delete",
                               titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                               middleText: "Do you want to delete this bill item?",
                               middleTextStyle: TextStyle(fontSize: 14),
                               radius: 12,
                               textConfirm: "OK",
                               onConfirm: () {
                                 controller.removeBill(billItem["id"]);
                                 controller.fetchBillList();
                                 controller.deleteEnable.value = !controller.deleteEnable.value;
                                 Get.back();
                               },
                             );
                           },
                           child: Container(
                             padding: EdgeInsets.all(8),
                             decoration: BoxDecoration(
                               color: Color(0xffFFE5E5), // soft red
                               borderRadius: BorderRadius.circular(12),
                             ),
                             child: Icon(
                               Icons.delete,
                               color: Color(0xffFF3B3B),
                               size: 20,
                             ),
                           ),
                         ),
                       ],
                     ),
                   );

                 })
         ) ),

       )
     ),
   );
  }
  
}




void openBottomSheet(AddBillController controller) async {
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
                controller.fetchBillList();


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



void showUpdateBillDialog( String billId, String oldTitle, AddBillController controller) {
  final TextEditingController titleController = TextEditingController(text: oldTitle);

  Get.defaultDialog(
    title: "Update Bill",
    titleStyle: TextStyle(fontWeight: FontWeight.bold),
    content: Column(
      children: [
        TextField(
          controller: titleController,
          decoration: InputDecoration(
            labelText: "Bill Title",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black,
              ),
              onPressed: () => Get.back(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                var newTitle = titleController.text.trim();
                if (newTitle.isNotEmpty) {
                  Map<String,dynamic>bill={};
                  bill.assign('billTitle', newTitle);
                  await controller.changBillTitle(billId, bill);
                  await controller.fetchBillList();
                  Get.back(); // Close dialog
                  Get.snackbar(
                    "Success",
                    "Bill title updated successfully",
                    backgroundColor: Colors.greenAccent,
                    snackPosition: SnackPosition.TOP,
                  );
                } else {
                  Get.snackbar(
                    "Error",
                    "Title cannot be empty",
                    backgroundColor: Colors.redAccent,
                    snackPosition: SnackPosition.TOP,
                  );
                }
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ],
    ),
  );
}
