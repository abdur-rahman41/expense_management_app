
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/investment/model/investment_model.dart';
import 'package:get/get.dart';

class InvestmentController extends GetxController {
  DatabaseService databaseService = DatabaseService();
  var userID = PreferenceManager.readData(key: 'user-id');
  RxList<InvestmentModel> investmentList = <InvestmentModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // loadDummyInvestments();
    fetchInvestmentList();
  }
fetchInvestmentList() async {
   var invest = await  databaseService.getInvestmentList(userID);
   print("Investment list :${invest}");
   investmentList.value = invest.map((e)=> InvestmentModel.fromJson(e)).toList();

}
  // void loadDummyInvestments() {
  //   final dummyInvestments = [
  //     InvestmentModel(
  //         investTitle: 'Bank Fixed Deposit',
  //         category: 'Bank',
  //         amount: 15000,
  //         profit: 4.2,
  //         date: '12 Oct 2025'),
  //     InvestmentModel(
  //         investTitle: 'Startup Investment',
  //         category: 'Business',
  //         amount: 25000,
  //         profit: 12.5,
  //         date: '05 May 2025'),
  //     InvestmentModel(
  //         investTitle: 'Stock Market',
  //         category: 'Other',
  //         amount: 10000,
  //         profit: -2.3,
  //         date: '18 Aug 2025'),
  //   ];
  //
  //   investmentList.value = dummyInvestments;
  // }

  double get totalInvestment =>
      investmentList.fold<double>(0.0, (sum, item) => sum + item.amount!);

}