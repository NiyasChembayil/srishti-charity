import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../services/api_service.dart';
import 'member_form_screen.dart';

class MemberListScreen extends StatefulWidget {
  const MemberListScreen({super.key});

  @override
  State<MemberListScreen> createState() => _MemberListScreenState();
}

class _MemberListScreenState extends State<MemberListScreen> {
  List<dynamic> members = [];
  bool loading = true;

  Future<void> _fetch() async {
    final token = context.read<AuthProvider>().token!;
    final data = await ApiService.get('/members/', token: token);
    setState(() {
      members = data;
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetch());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Members')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: members.length,
              itemBuilder: (_, i) => Card(
                child: ListTile(
                  title: Text(members[i]['name']),
                  subtitle: Text('${members[i]['phone']} • ${members[i]['area_name']}'),
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const MemberFormScreen()));
          _fetch();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
