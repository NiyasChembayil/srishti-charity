import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashboard_provider.dart';

class FinancialSummaryScreen extends StatelessWidget {
  const FinancialSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.watch<DashboardProvider>().data;
    final members = (data['member_summary'] as List?) ?? [];
    return Scaffold(
      appBar: AppBar(title: const Text('Financial Summary')),
      body: ListView.builder(
        itemCount: members.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            title: Text(members[i]['name']),
            subtitle: Text('Collection: ${members[i]['total_collection']} | Pending: ${members[i]['pending_amount']}'),
            trailing: Text('In hand: ${members[i]['money_in_hand']}'),
          ),
        ),
      ),
    );
  }
}
