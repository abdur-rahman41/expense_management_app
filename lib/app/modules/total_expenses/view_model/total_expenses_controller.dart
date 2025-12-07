import 'dart:ui';

import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_expense/model/add_expense_model.dart';
import 'package:get/get.dart';

class TotalExpensesController extends GetxController{

  // var currentDate = DateTime(2025, 9, 15).obs;
  DateTime currentDate = DateTime.now();
  var selectedDate = DateTime.now().obs;

  DatabaseService databaseService = DatabaseService();
  RxInt selectedTab = 0.obs;
  RxDouble totalExpense = 0.0.obs;
  RxList<ExpenseModel> totalExpenseList =  <ExpenseModel>[].obs;

  final userID = PreferenceManager.readData(key: 'user-id');
  RxMap<String, double> categoryTotals = RxMap<String, double>({
    "Rent": 100.0,
    "Shopping": 50.0,
    "Food": 150.0,
  });
  late var firstEntry = categoryTotals.entries.elementAt(0);
  late var secondEntry = categoryTotals.entries.elementAt(1);
  late var thirdEntry = categoryTotals.entries.elementAt(2);
  late Map<String, Color> categoryColors = {

    "${firstEntry}": Color(0xFF68A4EC),
    "${secondEntry}": Color(0xFFA9CBF4),
    "${thirdEntry}": Color(0xFF224BF0),
  };


  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    totalExpense.value = (await databaseService.getTotalExpense(userID));
    fetchExpense(currentDate);
    fetchExpenseSumByCategory();
  }


  fetchExpense(DateTime date) async {
    var expenseList = await databaseService.getSpecificExpenseList(userID,date);

    totalExpenseList.value =   expenseList.map((e)=> ExpenseModel.fromJson(e) ).toList();
    // print(" lenfth:${totalExpenseList.length}");

  }

  fetchExpenseSumByCategory() async {
   categoryTotals.value =  await databaseService.getExpenseSumByCategory(userID);
    print("Category : ${categoryTotals.value}");
  }


}