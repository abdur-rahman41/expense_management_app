import 'dart:math';

import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_expense/model/add_expense_model.dart';
import 'package:expense_management_app/app/modules/login/models/user_model.dart';
import 'package:get/get.dart';

class OverviewController extends GetxController{
 DatabaseService databaseService = DatabaseService();
 final userID = PreferenceManager.readData(key: 'user-id');
 late UserModel user;
 RxList<ExpenseModel> totalExpenseList =  <ExpenseModel>[].obs;

 RxInt selectedTabIndex = 0.obs;
 RxInt selectedEntriesIndex = 0.obs;
 RxDouble totalSalary = 0.0.obs;
 RxDouble totalExpense = 0.0.obs;


 @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
     user = Get.arguments[0] as UserModel;
    totalSalary.value = (await databaseService.getTotalIncome(user.uid!));
    totalExpense.value = (await databaseService.getTotalExpense(user.uid!));
    fetchExpense();

  }


  fetchExpense() async {
   var expenseList = await databaseService.getExpenseList(user.uid!);

   totalExpenseList.value =   expenseList.map((e)=> ExpenseModel.fromJson(e) ).toList();
   // print(" lenfth:${totalExpenseList.length}");

  }

 // fetchExpense()  {
 //    databaseService.getExpenseListSnapshot(user.uid!).listen((data){
 //      totalExpenseList.value =   data.docs.map((e)=> ExpenseModel.fromJson(e.data()) ).toList();
 //   });
 //
 //
 //   // print(" lenfth:${totalExpenseList.length}");
 //
 // }

}