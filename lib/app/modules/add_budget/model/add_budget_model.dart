class BudgetModel {
  final DateTime? createdAt;
  final String? budgetCategory;
  final String? amount;
  final String? payment;
  final String? description;

  BudgetModel(   {
    required this.createdAt,
    required this.budgetCategory,
    required this.amount,
    required this.payment,
    required  this.description,
  });


  Map<String, dynamic> toJson() {
    return {
      'createdAt':createdAt,
      'budgetCategory': budgetCategory,
      'amount': amount,
      'payment': payment,
      'description':description,


    };
  }

  factory BudgetModel.fromJson(Map<String, dynamic> json) {
    return BudgetModel(
      createdAt: json['createdAt'].toDate(),
      budgetCategory: json['budgetCategory'],
      amount: json['amount'],
      payment: json['payment'],
      description: json['description'],

    );
  }
}