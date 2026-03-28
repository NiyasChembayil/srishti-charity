import 'package:flutter/material.dart';

class PaymentStatusChip extends StatelessWidget {
  final bool paid;
  const PaymentStatusChip({super.key, required this.paid});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(paid ? 'Paid' : 'Unpaid'),
      backgroundColor: paid ? Colors.green.shade100 : Colors.red.shade100,
      labelStyle: TextStyle(color: paid ? Colors.green.shade900 : Colors.red.shade900),
    );
  }
}
