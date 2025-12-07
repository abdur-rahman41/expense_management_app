class DonationModel {
   String? id;
  final String title;
  final String recipient;
  final double amount;
  final String category;
  final String paymentMethod;
  final DateTime date;
  final String? note;


  DonationModel({
    required this.id,
    required this.title,
    required this.recipient,
    required this.amount,
    required this.category,
    required this.paymentMethod,
    required this.date,
    this.note,

  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'recipient': recipient,
      'amount': amount,
      'category': category,
      'paymentMethod': paymentMethod,
      'date': date.toIso8601String(),
      'note': note,

    };
  }

  factory DonationModel.fromMap(Map<String, dynamic> map) {
    return DonationModel(
      id: map['id'],
      title: map['title'],
      recipient: map['recipient'],
      amount: map['amount'],
      category: map['category'],
      paymentMethod: map['paymentMethod'],
      date: DateTime.parse(map['date']),
      note: map['note'],

    );
  }
}
