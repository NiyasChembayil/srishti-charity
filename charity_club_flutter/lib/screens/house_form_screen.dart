import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../services/api_service.dart';

class HouseFormScreen extends StatefulWidget {
  const HouseFormScreen({super.key});

  @override
  State<HouseFormScreen> createState() => _HouseFormScreenState();
}

class _HouseFormScreenState extends State<HouseFormScreen> {
  final form = GlobalKey<FormState>();
  final houseIdCtrl = TextEditingController();
  final ownerCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final feeCtrl = TextEditingController();
  final memberCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add House')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: form,
          child: ListView(
            children: [
              TextFormField(controller: houseIdCtrl, decoration: const InputDecoration(labelText: 'House ID'), validator: (v) => v!.isEmpty ? 'Required' : null),
              TextFormField(controller: ownerCtrl, decoration: const InputDecoration(labelText: 'Owner Name'), validator: (v) => v!.isEmpty ? 'Required' : null),
              TextFormField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone'), validator: (v) => v!.isEmpty ? 'Required' : null),
              TextFormField(controller: addressCtrl, decoration: const InputDecoration(labelText: 'Address'), validator: (v) => v!.isEmpty ? 'Required' : null),
              TextFormField(controller: feeCtrl, decoration: const InputDecoration(labelText: 'Yearly Fee'), validator: (v) => v!.isEmpty ? 'Required' : null),
              TextFormField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'House Login Password'), validator: (v) => v!.length < 6 ? 'Min 6 chars' : null),
              TextFormField(controller: memberCtrl, decoration: const InputDecoration(labelText: 'Assigned Member ID (optional)')),
              ElevatedButton(
                onPressed: () async {
                  if (!form.currentState!.validate()) return;
                  await ApiService.post('/houses/', {
                    'house_id': houseIdCtrl.text.trim(),
                    'owner_name': ownerCtrl.text.trim(),
                    'phone': phoneCtrl.text.trim(),
                    'address': addressCtrl.text.trim(),
                    'yearly_fee': feeCtrl.text.trim(),
                    'login_password': passCtrl.text.trim(),
                    if (memberCtrl.text.trim().isNotEmpty) 'assigned_member': int.parse(memberCtrl.text.trim()),
                  }, token: context.read<AuthProvider>().token!);
                  if (context.mounted) Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
