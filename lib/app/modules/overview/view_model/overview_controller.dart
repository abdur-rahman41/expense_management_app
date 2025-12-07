import 'dart:math';

import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_expense/model/add_expense_model.dart';
import 'package:expense_management_app/app/modules/entries/model/transaction_model.dart';
import 'package:expense_management_app/app/modules/login/models/user_model.dart';
import 'package:get/get.dart';

class OverviewController extends GetxController{
 DatabaseService databaseService = DatabaseService();

 late UserModel user;
 RxList<ExpenseModel> totalExpenseList =  <ExpenseModel>[].obs;
 RxList<TransactionModel> transactionList =  <TransactionModel>[].obs;

 RxInt selectedTabIndex = 0.obs;
 RxInt selectedEntriesIndex = 0.obs;
 RxDouble totalSalary = 0.0.obs;
 RxDouble totalMonthlySalary = 0.0.obs;
 RxDouble totalExpense = 0.0.obs;
 late String? userID;
 late UserModel User ;


 @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
      user = Get.arguments[0] as UserModel;
     userID =  PreferenceManager.readData(key: 'user-id');
    print("✅ Stored user-id: $userID");

    fetchExpense();
    fetchEntries();
    fetchTotalSalaryExpense();
    fetchUser();

  }
  fetchUser() async {
    var us =  await databaseService.loadUser(userID??'');
    User = UserModel(name: us!['name'], uid:us['uid'], gmail: us['gmail'], imgUrl: us['imgUrl']);
    
     print("user : $us");
  }


  fetchExpense() async {
   var expenseList = await databaseService.getExpenseList(userID??'');

   totalExpenseList.value =   expenseList.map((e)=> ExpenseModel.fromJson(e) ).toList();

  }

 fetchEntries() async {
   var  transaction = await databaseService.getSortedIncomeAndExpense(userId: userID??'',);
    // print("Transaction : ${transaction}");
   transactionList.value =   transaction.map((e)=> TransactionModel.fromJson(e) ).toList();
   for( var i in transactionList)
     {
       // print("${i.incomeCategory}   ${i.expenseCategory}");
       print(i.type);
     }
 }

 fetchTotalSalaryExpense() async {
   totalSalary.value = (await databaseService.getTotalIncome(userID??''));
  totalExpense.value = (await databaseService.getTotalExpense(userID??''));
   totalMonthlySalary.value = (await databaseService.getMonthlySalary(userID??''));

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