import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_expense/model/add_expense_model.dart';
import 'package:expense_management_app/app/modules/overview/view_model/overview_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddExpenseController extends GetxController{
  DatabaseService databaseService = DatabaseService();

  DateTime currentDate = DateTime.now();
  TextEditingController expenseTitle = TextEditingController();
  TextEditingController amount = TextEditingController();
  RxInt selectedIndex = 1.obs;



  FocusNode expenseFocus = FocusNode();
  FocusNode amountFocus = FocusNode();

  RxBool expenseFieldFocusBorder = false.obs;
  RxBool amountFieldFocusBorder = false.obs;


  DateTime selectedDate = DateTime.now();
  final userID = PreferenceManager.readData(key: 'user-id');
  late ExpenseModel expenseModel = ExpenseModel(selectedDate: formatDate(selectedDate), amount: amount.text, expenseCategory: selectedIndex.value == 1 ? 'Health' :  'Grocery', expenseTitle: expenseTitle.text, createdAt: currentDate);

  String formatDate(DateTime date) {

    return DateFormat('dd MMMM yyyy').format(date);
  }
  submitExpenseDeatils()
  async {
    var result =  await databaseService.addExpense(expenseModel.toJson(),userID);


    if(result)
    {
      var expenseList = await databaseService.getExpenseList(userID);
      Get.defaultDialog(
        title: "Success",
        titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        middleText: "Your income has been added successfully!",
        middleTextStyle: TextStyle(fontSize: 14),
        radius: 12,
        textConfirm: "OK",

        onConfirm: ()  {

          Get.back(); // close dialog
          Get.back(); // navigate back if needed
        },
      );
    }
    else
    {
      Get.defaultDialog(
        title: "Fail",
        titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        middleText: "Something went  wrong!",
        middleTextStyle: TextStyle(fontSize: 14),
        radius: 12,
        textConfirm: "Exit",

        onConfirm: () {
          // Get.put(OverviewController());
          Get.back(); // close dialog
          Get.back(); // navigate back if needed
        },
      );
    }

  }
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    expenseFocus.addListener((){

      if(expenseFocus.hasFocus)
      {
        expenseFieldFocusBorder.value = true;
      }
      else
      {
        expenseFieldFocusBorder.value = false;
      }
    });

    amountFocus.addListener((){

      if(amountFocus.hasFocus)
      {
        amountFieldFocusBorder.value=true;
      }
      else
      {
        amountFieldFocusBorder.value=false;
      }
    });



  }

}