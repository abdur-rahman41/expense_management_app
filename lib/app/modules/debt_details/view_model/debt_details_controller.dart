import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_debt/model/debt_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DebtDetailsController extends GetxController{
  DateTime currentDate = DateTime.now();
  DatabaseService databaseService = DatabaseService();
  Rx<DateTime> selectedDate = DateTime.now().obs;
  RxList<Map<String, dynamic>> debtHistoryList = <Map<String, dynamic>>[].obs;
  RxMap<String, dynamic> latestDebtHistory = <String, dynamic>{}.obs;
  RxMap<String, dynamic> latestDebtHistoryBYDate = <String, dynamic>{}.obs;


  String? userID;

  String formatDate(DateTime date) => DateFormat('dd MMMM yyyy').format(date);
  String formatMonth(DateTime date) => DateFormat('MMMM').format(date);
  String formatYear(DateTime date) => DateFormat('yyyy').format(date);
  RxInt selectedButton = 0.obs;
  DebtModel debtModel = DebtModel(createdAt: null, debtDate: '', dueDate: '', debtTitle: '', amount: '', description: '');
  bool isPaid =false;

  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    debtModel = Get.arguments[0];
     isPaid = Get.arguments[1];
    userID = await PreferenceManager.readData(key: 'user-id');
    fetchLatestDebtHistory();
    fetchLatestDebtHistoryByDate(currentDate);
    // print('debt id : ${debtModel.debtID}');
    // print('debt title : ${debtModel.debtTitle}');

  }



  fetchLatestDebtHistory() async {

    latestDebtHistory.value = (await  databaseService.getLatestDebtHistory(userId: userID??'', goalId: debtModel.debtID ??'',)) ?? {};
    // print("History : ${latestDebtHistory}");
  }
  fetchLatestDebtHistoryByDate(DateTime currentDate) async {

   var x = (await  databaseService.getLatestDebtHistoryByDate(userId: userID??'', goalId: debtModel.debtID ??'', targetDate: currentDate,)) ?? {};
    latestDebtHistoryBYDate.value = x;
   print("History latest : ${latestDebtHistoryBYDate.value}");
  }


  updateDebtHistory(double amount) async {
    double totalDebtAmount = double.tryParse(debtModel.amount??'')??0 ;
    if(amount >totalDebtAmount)
    {

      Get.snackbar(
        "Failure",
        "Your payment has been Failed!",
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.TOP,
      );
      // ErrorMessage.error('Your payment has  been added Failed!');
      return;
    }


   var result =  await databaseService.addDebtHistory(userId: userID??'', debtId: debtModel.debtID??'', amount: amount);
         var x=  await databaseService.updateDebtPayment(userId: userID??'', goalId:debtModel.debtID??'', amount: amount);

    if(result)
    {
      Get.snackbar(
        "Success",
        "Your payment has been added successfully!",
        backgroundColor: Colors.greenAccent,
        snackPosition: SnackPosition.TOP,
      );
    }
    else {
      ErrorMessage.error('Your payment has not been added successfully!');
    }
  }
}