import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_goal/model/goal_data_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddGoalController extends GetxController{
  DatabaseService databaseService = DatabaseService();
  TextEditingController goalTitleController = TextEditingController();
  TextEditingController amountController = TextEditingController();
   TextEditingController dateController = TextEditingController();
  DateTime dateTime = DateTime.now();
  DateTime selectedDate = DateTime.now();
  RxnString selectedValue = RxnString();



  FocusNode goalTitle = FocusNode();
  FocusNode amountFocus = FocusNode();

  RxBool goalFieldFocusBorder = false.obs;
  RxBool amountFieldFocusBorder = false.obs;
  late GoalDataModel goalDataModel = GoalDataModel(createdAt: dateTime, selectedDate: formatDate(selectedDate), title: goalTitleController.text, targetAmount: amountController.text, contributionType: selectedValue.value);
  final userID = PreferenceManager.readData(key: 'user-id');
  String formatDate(DateTime date) {

    return DateFormat('dd MMMM yyyy').format(date);
  }

  // Dropdown items
  final List<String> items = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
  ];

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    goalTitle.addListener((){

      if(goalTitle.hasFocus)
      {
        goalFieldFocusBorder.value = true;
      }
      else
      {
        goalFieldFocusBorder.value = false;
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



  submitGoalDeatils()
  async {
    if (goalTitleController.text.trim().isEmpty) {
      ErrorMessage.error('Please enter goal title');
      return;
    }
    if (amountController.text.trim().isEmpty) {
      ErrorMessage.error('Please enter amount');
      return;
    }

    var result =  await databaseService.addGoal(goalDataModel.toJson(),userID);

    if(result)
    {
      Get.back(result: 'back');
      Get.snackbar(
        "Success",
        "Your goal has been added successfully!",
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



}