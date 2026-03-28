import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/summary_card.dart';
import 'member_list_screen.dart';
import 'house_list_screen.dart';
import 'financial_summary_screen.dart';
import 'profile_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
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
      appBar: AppBar(title: const Text('Admin Dashboard')),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Sneham Admin')),
            ListTile(title: const Text('Members'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MemberListScreen()))),
            ListTile(title: const Text('Houses'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HouseListScreen()))),
            ListTile(title: const Text('Financial Summary'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FinancialSummaryScreen()))),
            ListTile(title: const Text('Profile'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()))),
            ListTile(title: const Text('Logout'), onTap: () => context.read<AuthProvider>().logout()),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SummaryCard(title: 'Total Members', value: '${d['total_members'] ?? 0}', color: Colors.blue),
          SummaryCard(title: 'Total Houses', value: '${d['total_houses'] ?? 0}', color: Colors.indigo),
          SummaryCard(title: 'Total Collected', value: '${d['total_collected'] ?? 0}', color: Colors.green),
          SummaryCard(title: 'Total Pending', value: '${d['total_pending'] ?? 0}', color: Colors.red),
        ],
      ),
    );
  }
}
