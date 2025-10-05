import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:get/get.dart';

class EntriesController  extends GetxController{
  RxInt selectedIndex = 0.obs;
  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');
  RxList transaction = [].obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchEntries();
  }

  fetchEntries() async {
     // transaction = await databaseService.getSortedIncomeAndExpense(expenseDocId: userID, incomeDocId: userID);
  }
}