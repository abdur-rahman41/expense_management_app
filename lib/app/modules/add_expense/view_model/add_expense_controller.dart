import 'package:expense_management_app/app/common_widgets/error_message.dart';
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
  late ExpenseModel expenseModel = ExpenseModel(selectedDate: formatDate(selectedDate), amount: amount.text, expenseCategory: selectedCategory.value, expenseTitle: expenseTitle.text, createdAt: currentDate,payment: selectedPayment?.value);
  RxnString? selectedPayment = RxnString();
  RxString selectedCategory='Health'.obs;


  final List<String> items = [
    "Google pay",
    "Bkash",
    "Nagad",
    "Rocket",
  ];
  String formatDate(DateTime date) {

    return DateFormat('dd MMMM yyyy').format(date);
  }
  submitExpenseDeatils()
  async {
    var result =  await databaseService.addExpense(expenseModel.toJson(),userID);


    if(result)
    {
      if (expenseTitle.text.trim().isEmpty) {
        ErrorMessage.error('Please enter income title');
        return;
      }
      if (amount.text.trim().isEmpty) {
        ErrorMessage.error('Please enter amount');
        return;
      }
      if (selectedPayment =='') {
        ErrorMessage.error('Please enter amount');
        return;
      }
      if (selectedCategory =='') {
        ErrorMessage.error('Please enter amount');
        return;
      }
      var expenseList = await databaseService.getExpenseList(userID);
      Get.back(result: 'back');// Close dialog
      Get.snackbar(
        "Success",
        "Your expense has been added successfully!",
        backgroundColor: Colors.greenAccent,
        snackPosition: SnackPosition.TOP,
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