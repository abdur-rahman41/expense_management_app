import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_income/model/add_icome_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddIncomeController extends GetxController{

  DatabaseService databaseService = DatabaseService();

  DateTime currentDate = DateTime.now();
  TextEditingController incomeTitle = TextEditingController();
  TextEditingController amount = TextEditingController();

  FocusNode incomeFocus = FocusNode();
  FocusNode amountFocus = FocusNode();

  RxBool incomeFieldFocusBorder = false.obs;
  RxBool amountFieldFocusBorder = false.obs;

  RxInt selectedIndex = 1.obs;
  DateTime selectedDate = DateTime.now();
  final userID = PreferenceManager.readData(key: 'user-id');
  late IncomeModel incomeModel = IncomeModel(selectedDate: formatDate(selectedDate), incomeTitle: incomeTitle.text, amount: amount.text, incomeCategory: selectedCategory!.value, createdAt: currentDate,payment: selectedPayment?.value,isMonthlySalary: isMonthSalary.value);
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
    if (incomeTitle.text.trim().isEmpty) {
      ErrorMessage.error('Please enter income title');
      return;
    }
    if (amount.text.trim().isEmpty) {
      ErrorMessage.error('Please enter amount');
      return;
    }
    if (selectedPayment =='') {
      ErrorMessage.error('Please select payment option');
      return;
    }
   var result =  await databaseService.addIncome(incomeModel.toJson(),userID);

   if(result)
     {

       Get.back(result: 'back');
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



  }
}