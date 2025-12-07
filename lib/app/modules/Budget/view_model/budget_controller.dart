import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_budget/model/add_budget_model.dart';
import 'package:get/get.dart';

class BudgetController extends GetxController{

  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');
  RxList<BudgetModel> budgetList =  <BudgetModel>[].obs;
  DateTime now = DateTime.now();
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchBudget();
  }


  fetchBudget() async {

    var list = await databaseService.getBudgetList(userID);

    budgetList.value =   list.map((e)=> BudgetModel.fromJson(e) ).toList();
    print(" budget:${budgetList.length}");

  }

}