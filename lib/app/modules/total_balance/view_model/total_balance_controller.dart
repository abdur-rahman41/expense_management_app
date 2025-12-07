import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/entries/model/transaction_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';



class TotalBalanceController extends GetxController{
  DateTime currentDate = DateTime.now();
  var selectedDate = DateTime.now().obs;
  RxDouble totalSalary = 0.0.obs;
  RxDouble totalExpense = 0.0.obs;
  var selectedMonth = DateTime.now().obs;
  RxList<TransactionModel> transactionList =  <TransactionModel>[].obs;
  DatabaseService databaseService = DatabaseService();
  String? userID;

  @override
  Future<void> onInit() async {
    super.onInit();
    userID = await PreferenceManager.readData(key: 'user-id');

    fetchMonthlyIncome();
    fetchMonthlyExpense();
    fetchEntries();
  }

  fetchMonthlyExpense() async {
    totalExpense.value = await databaseService.getTotalMonthlyExpense(userID??'', selectedMonth.value);
    print("Monthly expense: ${totalExpense.value}");
  }
  fetchMonthlyIncome() async {
    totalSalary.value = await databaseService.getTotalMonthlyIncome(userID??'', selectedMonth.value);
    print("Monthly income: ${totalSalary.value}");
  }

  // void _loadDummyData() {
  //   allTransactions.addAll([
  //     TransactionModel(title: "Salary", amount: 3000, date: DateTime(2025, 11, 2)),
  //     TransactionModel(title: "Groceries", amount: -450, date: DateTime(2025, 11, 3)),
  //     TransactionModel(title: "Freelance Work", amount: 1200, date: DateTime(2025, 11, 4)),
  //     TransactionModel(title: "Electric Bill", amount: -300, date: DateTime(2025, 11, 5)),
  //   ]);
  // }

  void nextMonth() {
    selectedMonth.value = DateTime(selectedMonth.value.year, selectedMonth.value.month + 1,selectedMonth.value.day,selectedMonth.value.hour,selectedMonth.value.minute,selectedMonth.value.second);
    fetchMonthlyIncome();
    fetchMonthlyExpense();
    fetchEntries();
  }

  void previousMonth() {
    selectedMonth.value = DateTime(selectedMonth.value.year, selectedMonth.value.month - 1,selectedMonth.value.day,selectedMonth.value.hour,selectedMonth.value.minute,selectedMonth.value.second);
    fetchMonthlyIncome();
    fetchMonthlyExpense();
    fetchEntries();
  }

  // List<TransactionModel> get filteredTransactions => allTransactions
  //     .where((tx) =>
  // tx.date.month == selectedMonth.value.month &&
  //     tx.date.year == selectedMonth.value.year)
  //     .toList();

  fetchEntries() async {
    var  transaction = await databaseService.getMonthlySortedIncomeAndExpense(userId: userID??'', date: selectedMonth.value,);
    // print("Transaction : ${transaction}");
    transactionList.value =   transaction.map((e)=> TransactionModel.fromJson(e) ).toList();
    for( var i in transactionList)
    {
      // print("${i.incomeCategory}   ${i.expenseCategory}");
      print(i.type);
    }
  }


  String  formattedMonth ()
  {
    return DateFormat("MMMM yyyy").format(selectedMonth.value);
  }

}