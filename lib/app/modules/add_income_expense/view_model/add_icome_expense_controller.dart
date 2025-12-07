import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/entries/model/transaction_model.dart';
import 'package:get/get.dart';

class AddIncomeExpenseController  extends GetxController{
  RxInt selectedIndex = 0.obs;
  final userID = PreferenceManager.readData(key: 'user-id');
  RxList<TransactionModel> transactionList =  <TransactionModel>[].obs;
  DatabaseService databaseService = DatabaseService();
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchEntries();


  }


  fetchEntries() async {
    print("latest entry");
    var  transaction = await databaseService.getSortedIncomeAndExpense(userId: userID,);
    transactionList.value =   transaction.map((e)=> TransactionModel.fromJson(e) ).toList();
  }
}