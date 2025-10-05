import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProcurementController extends GetxController{
  TextEditingController dateController = TextEditingController();
  DateTime dateTime = DateTime.now();
  DateTime selectedDate = DateTime.now();


  RxnString selectedValue = RxnString();
}