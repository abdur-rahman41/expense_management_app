import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_debt/model/debt_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DebtController extends GetxController{
  RxInt selectedTab = 0.obs;
  RxList<DebtModel>debtList=<DebtModel>[].obs;
  RxList<DebtModel>paidDebtList=<DebtModel>[].obs;
  RxList<DebtModel>unPaidDebtList=<DebtModel>[].obs;
  RxDouble totalDebtAmt = 0.0.obs;

  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchDebtList();
  }


  fetchDebtList() async {
      var debt = await databaseService.getDebtList(userID);
      paidDebtList.value = debt
          .where((e) {
        double totalAmt = double.tryParse(e['amount'] ?? '0') ?? 0;
        double paidAmt = double.tryParse(e['paidAmt']?.toString() ?? '0') ?? 0;
        return paidAmt == totalAmt;
      })
          .map((e) => DebtModel.fromJson(e))
          .toList();
      unPaidDebtList.value = debt
          .where((e) {
        double totalAmt = double.tryParse(e['amount'] ?? '0') ?? 0;
        double paidAmt = double.tryParse(e['paidAmt']?.toString() ?? '0') ?? 0;
        totalDebtAmt.value+= totalAmt-paidAmt;
        print("Debt amount: ${totalDebtAmt.value}");

        return paidAmt != totalAmt;
      })
          .map((e) => DebtModel.fromJson(e))
          .toList();

     debtList.value = debt.map((e)=>DebtModel.fromJson(e)).toList();
      print("Total debts: ${paidDebtList.length}");
      print("Paid debts: ${unPaidDebtList.length}");
     // print("Length ${debtList.length}");
     // // print(debt.first['id'])
     //  print(" ID ${debtList.first.debtID}");
  }
}