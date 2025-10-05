import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_income/model/add_icome_model.dart';
import 'package:flutter/cupertino.dart';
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
  late IncomeModel incomeModel = IncomeModel(selectedDate: formatDate(selectedDate), incomeTitle: incomeTitle.text, amount: amount.text, incomeCategory: selectedIndex.value == 1 ? 'Salary' :  'Rewards', createdAt: currentDate);

  String formatDate(DateTime date) {

    return DateFormat('dd MMMM yyyy').format(date);
  }
  submitIcomeDeatils()
  async {
   var result =  await databaseService.addIncome(incomeModel.toJson(),userID);

   if(result)
     {
       Get.defaultDialog(
         title: "Success",
         titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
         middleText: "Your income has been added successfully!",
         middleTextStyle: TextStyle(fontSize: 14),
         radius: 12,
         textConfirm: "OK",

         onConfirm: () {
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