import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_debt/model/debt_model.dart';
import 'package:expense_management_app/app/modules/set_remainders/model/remainder_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddDebtController extends GetxController{

  DatabaseService databaseService = DatabaseService();
  TextEditingController debtTitle = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remainderDateController = TextEditingController();
  TextEditingController dueDateController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  DateTime dateTime = DateTime.now();
  DateTime remainderDate = DateTime.now();
  DateTime dueDate = DateTime.now();



  RxnString selectedBill = RxnString();
  RxnString selectedFrequency = RxnString();

  FocusNode incomeFocus = FocusNode();
  FocusNode amountFocus = FocusNode();
  FocusNode descriptionFocus = FocusNode();

  RxBool incomeFieldFocusBorder = false.obs;
  RxBool amountFieldFocusBorder = false.obs;
  RxBool descriptionFieldFocusBorder = false.obs;

  final userID = PreferenceManager.readData(key: 'user-id');
  late DebtModel debtModel = DebtModel(createdAt: dateTime,   amount: amountController.text, dueDate: formatDate(dueDate), debtDate: formatDate(remainderDate), debtTitle:debtTitle.text, description: descriptionController.text);
  String formatDate(DateTime date) {

    return DateFormat('dd MMMM yyyy').format(date);
  }
  List<String> titles=[];
  final RxList<String> billItems = <String>[
    "Car Nhan",
    "Iphone 15 pro",
    "House",
    "Shopping",
  ].obs;

  final List<String> frequencyItems = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
  ];

  @override
  void onInit() {
    // TODO: implement onInit
    fetchBillList();
    super.onInit();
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

    if(incomeFocus.hasFocus)
      {
        incomeFieldFocusBorder.value= true;
      }
    else
      {
        incomeFieldFocusBorder.value = false;
      }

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

  }

  submitDebtDeatils()
  async {
    if (debtTitle.text.trim().isEmpty) {
      ErrorMessage.error('Please enter title');
      return;
    }


    if (amountController.text.trim().isEmpty) {
      ErrorMessage.error('Please enter amount');
      return;
    }

    var result =  await databaseService.addDebt(debtModel.toJson(),userID);

    if(result)
    {
      // Get.defaultDialog(
      //   title: "Success",
      //   titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      //   middleText: "Your Debt has been added successfully!",
      //   middleTextStyle: TextStyle(fontSize: 14),
      //   radius: 12,
      //   textConfirm: "OK",
      //
      //   onConfirm: () {
      //     Get.back(); // close dialog
      //     Get.back(); // navigate back if needed
      //   },
      // );
      Get.back();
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


  submitBill(Map<String,String>billTitle) async {

    var result =  await databaseService.addNewBill(billTitle,userID);
  }
  fetchBillList() async {
    var bills = await databaseService.getBillList(userID);

    if (bills != null && bills.isNotEmpty) {

      List<String> titles = bills
          .map((bill) => bill['billTitle'].toString())
          .toList();

      print("Fetched Bill Titles: $titles");


      billItems
        ..clear()
        ..addAll(titles);

      update();
    }
  }

}