import 'package:cloud_firestore/cloud_firestore.dart';

class IncomeModel {
  final DateTime? createdAt;
  final String? selectedDate;
  final String? incomeTitle;
  final String? amount;
  final String? payment;
  final String? incomeCategory;
  final bool? isMonthlySalary;

  IncomeModel(  {
    required this.createdAt,
    required this.selectedDate,
    required this.incomeTitle,
    required this.amount,
    required this.incomeCategory,
    required this.payment,
    required this.isMonthlySalary,

  });


  Map<String, dynamic> toJson() {
    return {
      'createdAt':createdAt,
      'selectedDate': selectedDate,
      'title': incomeTitle,
      'amount': amount,
      'payment': payment,
      'incomeCategory': incomeCategory,
      'isMonthlySalary':isMonthlySalary,

    };
  }

  factory IncomeModel.fromJson(Map<String, dynamic> json) {
    return IncomeModel(
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      selectedDate: json['selectedDate'],
      incomeTitle: json['title'],
      amount: json['amount'],
       incomeCategory:json['incomeCategory'],
      payment: json['payment'],
      isMonthlySalary: json['isMonthlySalary'],
    );
  }
}