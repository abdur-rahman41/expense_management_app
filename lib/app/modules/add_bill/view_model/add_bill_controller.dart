import 'dart:math';

import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddBillController extends GetxController{

  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');
  TextEditingController titleController = TextEditingController();
  RxBool deleteEnable = false.obs;
  final RxList<String> billItems = <String>[

    "Shopping",
  ].obs;
  RxList<Map<String, dynamic>> billList = <Map<String, dynamic>>[].obs;

  var bill;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchBillList();


  }



   fetchBillList() async {
    try {
      print('bill');
      final result = await databaseService.getBillList(userID);
      billList.value = result;
      print("Bill List ${result}");
      print(billList);
    } catch (e) {
      print(e);
      Get.snackbar("Error", "Failed to load bills: $e",

          snackPosition: SnackPosition.TOP);
    }
  }


  submitBill(Map<String,String>billTitle) async {

    var result =  await databaseService.addNewBill(billTitle,userID);
  }

  removeBill(String billID) async {
    await databaseService.deleteBill(userID, billID);
  }
  changBillTitle(String billId, Map<String,dynamic>updatedData) async {
        await databaseService.updateBill(userID, billId, updatedData);
  }
}