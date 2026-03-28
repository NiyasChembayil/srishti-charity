class PaymentModel {
  final int id;
  final double amount;
  final String date;
  final int year;

  PaymentModel({
    required this.id,
    required this.amount,
    required this.date,
    required this.year,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) => PaymentModel(
        id: json['id'],
        amount: double.parse(json['amount'].toString()),
        date: json['date'],
        year: json['year'],
      );
}
