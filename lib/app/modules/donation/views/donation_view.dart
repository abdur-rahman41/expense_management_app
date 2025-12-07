import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/modules/debt/view_model/debt_controller.dart';
import 'package:expense_management_app/app/modules/donation/view_model/donation_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class DonationView extends GetView<DonationController>{
  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Donation',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back(result: 'back');
        }),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff264DF0),
        onPressed: () => showAddDonationBottomSheet(context, controller),
        child: const Icon(Icons.add,color: Colors.white,),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Obx(() => Card(
                elevation: 3,
                color: const Color(0xff264DF0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Donation:",
                        style: TextStyle(
                            fontSize: 18, fontWeight:FontWeight.w300,color:Colors.white),
                      ),
                      Text(
                        "৳${controller.totalDonation.value.toStringAsFixed(2)}",
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color:   Colors.white),
                      ),
                    ],
                  ),
                ),
              )),
              const SizedBox(height: 10),
              Container(
                child: Obx(() {
                  if (controller.donations.isEmpty) {
                    return const Center(child: Text("No donations yet."));
                  }
                  return ListView.builder(
                    itemCount: controller.donations.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final donation = controller.donations[index];
                      return Container(

                        decoration: BoxDecoration(
                          color:const Color(0xff264DF0).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12)
                              
                        ),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding:  const EdgeInsets.symmetric(vertical: 8,horizontal: 12),
                        // child: ListTile(
                        //
                        //   title: Text(donation.title),
                        //   subtitle: Text(
                        //       "${donation.recipient} | ${donation.category} | ${donation.paymentMethod}\n${donation.date.toLocal().toString().split(' ')[0]}"),
                        //   trailing: Column(
                        //     mainAxisAlignment: MainAxisAlignment.start,
                        //     children: [
                        //       Text(
                        //         "৳${donation.amount}",
                        //         style:  TextStyle(
                        //             color: Colors.teal,
                        //             fontWeight: FontWeight.bold),
                        //       ),
                        //       IconButton(
                        //         onPressed: () =>
                        //             controller.deleteDonation(donation.id),
                        //         icon:  Icon(Icons.delete, color: Colors.red),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(donation.title),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                             "${donation.recipient} | ${donation.category} | ${donation.paymentMethod}"),
                                    // Text(donation.date.toLocal().toString().split(' ')[0]),

                                  ],
                                ),
                                Text(donation.date.toLocal().toString().split(' ')[0]),

                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                      Text(
                                        "৳${donation.amount}",
                                        style:  TextStyle(
                                             color: Colors.blue,
                                             fontWeight: FontWeight.bold),
                                       ),
                                       IconButton(
                                         onPressed: (){
                                           controller.deleteDonation(donation.id??'');
                                           controller.fetchDonation();
                                         },

                                         icon:  Icon(Icons.delete, color: Colors.red),
                                       ),

                              ],
                            )
                          ],
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );;
  }

}




void _showAddDonationDialog(BuildContext context, DonationController controller) {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController recipientController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController paymentMethodController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  // showDialog(
  //   context: context,
  //   builder: (_) => AlertDialog(
  //     title: const Text("Add Donation"),
  //     content: SingleChildScrollView(
  //       child: Column(
  //         children: [
  //           TextField(
  //               controller: titleController,
  //               decoration: const InputDecoration(labelText: "Title")),
  //           TextField(
  //               controller: recipientController,
  //               decoration: const InputDecoration(labelText: "Recipient")),
  //           TextField(
  //               controller: amountController,
  //               keyboardType: TextInputType.number,
  //               decoration: const InputDecoration(labelText: "Amount")),
  //           TextField(
  //               controller: categoryController,
  //               decoration: const InputDecoration(labelText: "Category")),
  //           TextField(
  //               controller: paymentMethodController,
  //               decoration:
  //               const InputDecoration(labelText: "Payment Method")),
  //           TextField(
  //               controller: noteController,
  //               decoration: const InputDecoration(labelText: "Note")),
  //         ],
  //       ),
  //     ),
  //     actions: [
  //       TextButton(
  //           onPressed: () => Get.back(), child: const Text("Cancel")),
  //       ElevatedButton(
  //         style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
  //         onPressed: () {
  //           controller.addDonation(
  //             title: titleController.text,
  //             recipient: recipientController.text,
  //             amount: double.tryParse(amountController.text) ?? 0.0,
  //             category: categoryController.text,
  //             paymentMethod: paymentMethodController.text,
  //             date: DateTime.now(),
  //             note: noteController.text,
  //           );
  //           Get.back();
  //           titleController.clear();
  //           recipientController.clear();
  //           amountController.clear();
  //           categoryController.clear();
  //           paymentMethodController.clear();
  //           noteController.clear();
  //         },
  //         child: const Text("Add"),
  //       ),
  //     ],
  //   ),
  // );
  Get.bottomSheet(
      Container(
      child:SingleChildScrollView(
        child: Column(
          children: [
            TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title")),
            TextField(
                controller: recipientController,
                decoration: const InputDecoration(labelText: "Recipient")),
            TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Amount")),
            TextField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: "Category")),
            TextField(
                controller: paymentMethodController,
                decoration:
                const InputDecoration(labelText: "Payment Method")),
            TextField(
                controller: noteController,
                decoration: const InputDecoration(labelText: "Note")),
          ],
        ),
      ) ,
  ));
}



void showAddDonationBottomSheet(BuildContext context, DonationController controller) {
  final titleController = TextEditingController();
  final recipientController = TextEditingController();
  final amountController = TextEditingController();
  final categoryController = TextEditingController();
  final paymentMethodController = TextEditingController();
  final noteController = TextEditingController();

  Get.bottomSheet(
    isScrollControlled: true, // 👈 Important for full height + keyboard adjustment
    Container(
      padding: EdgeInsets.only(
        top: 16,
        left: 16,
        right: 16,
        // this prevents keyboard from covering fields
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag indicator
            Center(
              child: Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                "Add Donation",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),

            // Fields
            _buildTextField(titleController, "Title"),
            _buildTextField(recipientController, "Recipient"),
            _buildTextField(amountController, "Amount", isNumber: true),
            _buildTextField(categoryController, "Category"),
            _buildTextField(paymentMethodController, "Payment Method"),
            _buildTextField(noteController, "Note"),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: Get.back,
                  child: const Text("Cancel"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff264DF0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    controller.submitDonation(
                      title: titleController.text.trim(),
                      recipient: recipientController.text.trim(),
                      amount: double.tryParse(amountController.text) ?? 0.0,
                      category: categoryController.text.trim(),
                      paymentMethod: paymentMethodController.text.trim(),
                      date: DateTime.now(),
                      note: noteController.text.trim(),
                    );
                    controller.fetchDonation();
                    Get.back();
                  },
                  child: const Text("Add",style: TextStyle(color: Colors.white),),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildTextField(TextEditingController controller, String label, {bool isNumber = false}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(

        // labelText: label,
        hintText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 1.5),
            borderRadius: BorderRadius.circular(10)
        ),
      ),
    ),
  );
}
