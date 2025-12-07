import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_income/model/add_icome_model.dart';
import 'package:get/get.dart';

class TotalIncomeController extends GetxController {
  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');

  RxDouble totalIncome = 0.0.obs;
  RxList<IncomeModel> totalIncomeList =  <IncomeModel>[].obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchIncomeList();
    totalIncome = Get.arguments[0] as RxDouble;

  }




  fetchIncomeList() async {
    var incomeList = await databaseService.getIncomeList(userID);

    totalIncomeList.value =   incomeList.map((e)=> IncomeModel.fromJson(e) ).toList();
    // print(" lenfth:${totalExpenseList.length}");

  }
}