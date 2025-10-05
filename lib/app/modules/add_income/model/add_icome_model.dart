class IncomeModel {
  final DateTime? createdAt;
  final String? selectedDate;
  final String? incomeTitle;
  final String? amount;
  final String? incomeCategory;

  IncomeModel(  {
    required this.createdAt,
    required this.selectedDate,
    required this.incomeTitle,
    required this.amount,
    required this.incomeCategory,

  });


  Map<String, dynamic> toJson() {
    return {
      'createdAT':createdAt,
      'selectedDate': selectedDate,
      'title': incomeTitle,
      'amount': amount,
      'incomeCategory': incomeCategory,
    };
  }

  factory IncomeModel.fromJson(Map<String, dynamic> json) {
    return IncomeModel(
      createdAt: DateTime.parse(json['createdAt']),
      selectedDate: json['selectedDate'],
      incomeTitle: json['title'],
      amount: json['amount'],
       incomeCategory:json['incomeCategory'],
    );
  }
}