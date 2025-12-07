


import 'package:cloud_firestore/cloud_firestore.dart';

class GoalDataModel {
  final String? goalDetailsID;
  final DateTime? createdAt;
  final String? selectedDate;
  final String? title;
  final String? targetAmount;
  final String? contributionType;
   String? savingsAmount;

  GoalDataModel(  {
    this.goalDetailsID,
    required this.createdAt,
    required this.selectedDate,
    required this.title,
    required this.targetAmount,
    required this.contributionType,
     this.savingsAmount,

  });


  Map<String, dynamic> toJson() {
    return {
      'id':goalDetailsID,
      'createdAt':createdAt,
      'selectedDate': selectedDate,
      'title': title,
      'amount': targetAmount,
      'incomeCategory': contributionType,
      'savingsAmount':savingsAmount,

    };
  }

  factory GoalDataModel.fromJson(Map<String, dynamic> json) {
    return GoalDataModel(
      goalDetailsID: json['id'],
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      selectedDate: json['selectedDate'],
      title: json['title'],
      targetAmount: json['amount'],
      contributionType:json['incomeCategory'],
      savingsAmount: json['savingsAmount'],

    );
  }
}