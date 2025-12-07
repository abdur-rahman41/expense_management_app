import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_income/model/add_icome_model.dart';
import 'package:expense_management_app/app/modules/investment/model/investment_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddInvestmentController extends GetxController{


  DatabaseService databaseService = DatabaseService();

  DateTime currentDate = DateTime.now();
  TextEditingController investTitle = TextEditingController();
  TextEditingController amount = TextEditingController();
  TextEditingController profit = TextEditingController();

  FocusNode investFocus = FocusNode();
  FocusNode amountFocus = FocusNode();
  FocusNode profitFocus = FocusNode();

  RxBool incomeFieldFocusBorder = false.obs;
  RxBool amountFieldFocusBorder = false.obs;
  RxBool profitFieldFocusBorder = false.obs;

  RxInt selectedIndex = 1.obs;
  DateTime selectedDate = DateTime.now();
  final userID = PreferenceManager.readData(key: 'user-id');
  late double? parsedAmount = double.tryParse(amount.text.trim());
  late double? parsedProfit = double.tryParse(profit.text.trim());

  late IncomeModel incomeModel = IncomeModel(selectedDate: formatDate(selectedDate), incomeTitle: investTitle.text, amount: amount.text, incomeCategory: selectedCategory!.value, createdAt: currentDate,payment: selectedPayment?.value,isMonthlySalary: isMonthSalary.value);
   late InvestmentModel investModel = InvestmentModel(investTitle: investTitle.text, category: selectedCategory.value, amount: parsedAmount??0, profit: parsedProfit??0, date: formatDate(selectedDate));
  RxnString? selectedPayment = RxnString();
  RxString selectedCategory=''.obs;
  RxBool isMonthSalary = false.obs;

  final List<String> items = [
    "Google pay",
    "Bkash",
    "Nagad",
    "Rocket",
  ];
  String formatDate(DateTime date) {

    return DateFormat('dd MMMM yyyy').format(date);
  }
  submitIcomeDeatils()
  async {
    if (investTitle.text.trim().isEmpty) {
      ErrorMessage.error('Please enter invest title');
      return;
    }
    if (amount.text.trim().isEmpty) {
      ErrorMessage.error('Please enter amount');
      return;
    }
    if (profit.text.trim().isEmpty) {
      ErrorMessage.error('Please enter profit amount');
      return;
    }
    var result =  await databaseService.addIncome(incomeModel.toJson(),userID);

    if(result)
    {

      Get.back();// Close dialog
      Get.snackbar(
        "Success",
        "Your income has been added successfully!",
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



  submitInvestDeatils()
  async {
    if (investTitle.text.trim().isEmpty) {
      ErrorMessage.error('Please enter invest title');
      return;
    }
    if (amount.text.trim().isEmpty) {
      ErrorMessage.error('Please enter amount');
      return;
    }
    if (profit.text.trim().isEmpty) {
      ErrorMessage.error('Please enter profit amount');
      return;
    }
    var result =  await databaseService.addInvest(investModel.toJson(),userID);

    if(result)
    {

      Get.back(result: 'back');
      Get.snackbar(
        "Success",
        "Your Invest has been added successfully!",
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

    investFocus.addListener((){

      if(investFocus.hasFocus)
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

    profitFocus.addListener((){
      if(profitFocus.hasFocus)
        {
          profitFieldFocusBorder.value=true;
        }
      else
        {
          profitFieldFocusBorder.value=false;
        }
    });


  }

}
