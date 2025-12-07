
import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_budget/model/add_budget_model.dart';
import 'package:expense_management_app/app/modules/add_expense/model/add_expense_model.dart';
import 'package:expense_management_app/app/modules/add_income/model/add_icome_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddBudgetController extends GetxController{

  DatabaseService databaseService = DatabaseService();

  DateTime currentDate = DateTime.now();
  TextEditingController amountController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  FocusNode incomeFocus = FocusNode();
  FocusNode amountFocus = FocusNode();
  FocusNode descriptionFocus = FocusNode();

  RxBool incomeFieldFocusBorder = false.obs;
  RxBool amountFieldFocusBorder = false.obs;
  RxBool descriptionFieldFocusBorder = false.obs;

  RxInt selectedIndex = 1.obs;
  DateTime selectedDate = DateTime.now();
  final userID = PreferenceManager.readData(key: 'user-id');

  late BudgetModel budgetModel = BudgetModel(createdAt: selectedDate, budgetCategory: selectedBudgetCategory!.value, amount: amountController.text, payment: selectedPayment!.value, description: descriptionController.text);
  RxnString? selectedPayment = RxnString();
  RxnString? selectedBudgetCategory = RxnString();

  RxBool isMonthSalary = false.obs;
  RxList<ExpenseModel> totalExpenseList =  <ExpenseModel>[].obs;
  RxList<String> budgetCategoryList =<String>[].obs;
  final List<String> items = [
    "Google pay",
    "Bkash",
    "Nagad",
    "Rocket",
  ];
  String formatDate(DateTime date) {

    return DateFormat('dd MMMM yyyy').format(date);
  }
  submitBudgetDeatils()
  async {
    // if (budgetCategoryController.text.trim().isEmpty) {
    //   ErrorMessage.error('Please enter income title');
    //   return;
    // }
    if (amountController.text.trim().isEmpty) {
      ErrorMessage.error('Please enter amount');
      return;
    }
    if (selectedPayment =='') {
      ErrorMessage.error('Please enter amount');
      return;
    }
    var result =  await databaseService.addBudget(budgetModel.toJson(),userID);

    if(result)
    {
      // Get.defaultDialog(
      //   title: "Success",
      //   titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      //   middleText: "Your income has been added successfully!",
      //   middleTextStyle: TextStyle(fontSize: 14),
      //   radius: 12,
      //   textConfirm: "OK",
      //
      //   onConfirm: () {
      //     Get.back(); // close dialog
      //     Get.back(); // navigate back if needed
      //   },
      // );

      Get.back();// Close dialog
      Get.snackbar(
        "Success",
        "Your budget has been added successfully!",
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

    incomeFocus.addListener((){

      if(incomeFocus.hasFocus)
      {
        incomeFieldFocusBorder.value = true;
      }
      else
      {
        incomeFieldFocusBorder.value = false;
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

    descriptionFocus.addListener((){
      if(descriptionFocus.hasFocus)
        {
          descriptionFieldFocusBorder.value = true;
        }
      else
        {
          descriptionFieldFocusBorder.value = false;
        }
    });
    fetchExpense();

  }


  fetchExpense() async {
    var expenseList = await databaseService.getExpenseList(userID);

    totalExpenseList.value =   expenseList.map((e)=> ExpenseModel.fromJson(e) ).toList();
    for( var i in totalExpenseList)
      {
        if(!budgetCategoryList.contains(i.expenseCategory))
          {
            budgetCategoryList.add(i.expenseCategory??'');
          }



      }
    print("Category: ${budgetCategoryList}");
    // print(" lenfth:${totalExpenseList.length}");

  }

}