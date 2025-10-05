import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddGoalController extends GetxController{
  TextEditingController goalTitleController = TextEditingController();
  TextEditingController amountController = TextEditingController();
   TextEditingController dateController = TextEditingController();
  DateTime dateTime = DateTime.now();
  DateTime selectedDate = DateTime.now();


  RxnString selectedValue = RxnString();


  // Dropdown items
  final List<String> items = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
  ];

  Future<void> pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),   // default today
      firstDate: DateTime(2000),     // earliest date
      lastDate: DateTime(2100),      // latest date
    );

    if (pickedDate != null) {
      dateController.text =
      "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
    }
  }

}