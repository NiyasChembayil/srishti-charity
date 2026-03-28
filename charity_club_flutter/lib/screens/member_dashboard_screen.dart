import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/summary_card.dart';
import 'house_list_screen.dart';
import 'profile_screen.dart';

class MemberDashboardScreen extends StatefulWidget {
  const MemberDashboardScreen({super.key});

  @override
  State<MemberDashboardScreen> createState() => _MemberDashboardScreenState();
}

class _MemberDashboardScreenState extends State<MemberDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().fetchDashboard(context.read<AuthProvider>().token!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final d = context.watch<DashboardProvider>().data;
    return Scaffold(
      appBar: AppBar(title: const Text('Member Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SummaryCard(title: 'Assigned Houses', value: '${d['total_houses'] ?? 0}', color: Colors.blue),
          SummaryCard(title: 'Paid Count', value: '${d['paid_count'] ?? 0}', color: Colors.green),
          SummaryCard(title: 'Unpaid Count', value: '${d['unpaid_count'] ?? 0}', color: Colors.red),
          SummaryCard(title: 'Collection', value: '${d['total_collection'] ?? 0}', color: Colors.green),
          SummaryCard(title: 'Pending', value: '${d['pending_amount'] ?? 0}', color: Colors.red),
          SummaryCard(title: 'Money In Hand', value: '${d['money_in_hand'] ?? 0}', color: Colors.orange),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HouseListScreen())),
            child: const Text('View Houses'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
            child: const Text('Profile'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<AuthProvider>().logout(),
        child: const Icon(Icons.logout),
      ),
    );
  }
}
