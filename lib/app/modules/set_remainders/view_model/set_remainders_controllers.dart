import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SetRemaindersController extends GetxController{


  TextEditingController goalTitleController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  DateTime dateTime = DateTime.now();
  DateTime selectedDate = DateTime.now();


  RxnString selectedValue = RxnString();



  final List<String> items = [
    "Car Nhan",
    "Iphone 15 pro",
    "House",
    "Shopping",
  ];


}