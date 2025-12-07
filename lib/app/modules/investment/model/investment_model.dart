class InvestmentModel {
  final String? investTitle;
  final String? category;
  final double? amount;
  final double? profit;
  final String? date;

  InvestmentModel({
    required this.investTitle,
    required this.category,
    required this.amount,
    required this.profit,
    required this.date,
  });
 factory InvestmentModel.fromJson(Map<String,dynamic>json){
   return InvestmentModel(investTitle: json['investTitle'], category: json['category'], amount: json['amount'], profit: json['profit'], date: json['date']);
 }
 Map<String,dynamic>toJson(){
   return{
     'investTitle':investTitle,
     'category':category,
     'amount':amount,
     'profit':profit,
     'date':date

   };
 }
}