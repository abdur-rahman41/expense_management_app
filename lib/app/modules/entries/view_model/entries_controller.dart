import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/entries/model/transaction_model.dart';
import 'package:get/get.dart';

class EntriesController  extends GetxController{
  RxInt selectedIndex = 0.obs;
  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');
  RxList<TransactionModel> transactionList =  <TransactionModel>[].obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchEntries();
  }

  fetchEntries() async {
   var  transaction = await databaseService.getSortedIncomeAndExpense(userId: userID,);
   print(transaction);
     transactionList.value =   transaction.map((e)=> TransactionModel.fromJson(e) ).toList();
   for( var i in transactionList)
   {
     // print("${i.incomeCategory}   ${i.expenseCategory}");
     print(i.type);
   }
  }
}