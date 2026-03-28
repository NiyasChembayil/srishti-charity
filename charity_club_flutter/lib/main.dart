import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/house_provider.dart';
import 'providers/dashboard_provider.dart';
import 'providers/note_provider.dart';
import 'screens/login_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/member_dashboard_screen.dart';
import 'screens/house_dashboard_screen.dart';

void main() {
  runApp(const SnehamApp());
}

class SnehamApp extends StatelessWidget {
  const SnehamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..tryAutoLogin()),
        ChangeNotifierProvider(create: (_) => HouseProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
        ChangeNotifierProvider(create: (_) => NoteProvider()),
      ],
      child: MaterialApp(
        title: 'Sneham Charity Club',
        theme: ThemeData(primarySwatch: Colors.green),
        home: const RootScreen(),
      ),
    );
  }
}

class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (auth.loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (!auth.isAuthenticated) return const LoginScreen();
    switch (auth.userRole) {
      case 'admin':
        return const AdminDashboardScreen();
      case 'member':
        return const MemberDashboardScreen();
      default:
        return const HouseDashboardScreen();
    }
  }
}
