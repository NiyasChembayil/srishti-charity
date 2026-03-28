import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/house_model.dart';
import '../providers/auth_provider.dart';
import '../providers/house_provider.dart';
import '../providers/note_provider.dart';
import '../widgets/payment_status_chip.dart';

class HouseDetailScreen extends StatefulWidget {
  final HouseModel house;
  const HouseDetailScreen({super.key, required this.house});

  @override
  State<HouseDetailScreen> createState() => _HouseDetailScreenState();
}

class _HouseDetailScreenState extends State<HouseDetailScreen> {
  final noteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final token = context.read<AuthProvider>().token!;
      await context.read<HouseProvider>().fetchPaymentHistory(token, widget.house.id);
      await context.read<NoteProvider>().fetchNotes(token, widget.house.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final houseP = context.watch<HouseProvider>();
    final noteP = context.watch<NoteProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('House ${widget.house.houseId}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: Text(widget.house.ownerName),
              subtitle: Text(widget.house.address),
              trailing: PaymentStatusChip(paid: widget.house.paymentStatus),
            ),
          ),
          if (auth.userRole == 'member' || auth.userRole == 'admin')
            ElevatedButton(
              onPressed: () async {
                await houseP.markPaid(auth.token!, widget.house.id);
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Mark as Paid'),
            ),
          const SizedBox(height: 12),
          const Text('Payment History', style: TextStyle(fontWeight: FontWeight.bold)),
          ...houseP.paymentHistory.map((p) => ListTile(title: Text('Year ${p.year}'), trailing: Text('Rs ${p.amount}'), subtitle: Text(p.date))),
          const SizedBox(height: 12),
          const Text('Notes', style: TextStyle(fontWeight: FontWeight.bold)),
          ...noteP.notes.map((n) => ListTile(title: Text(n.text), subtitle: Text('${n.createdByPhone} • ${n.createdAt}'))),
          TextField(controller: noteCtrl, decoration: const InputDecoration(labelText: 'Add note')),
          ElevatedButton(
            onPressed: () async {
              if (noteCtrl.text.trim().isEmpty) return;
              await noteP.addNote(auth.token!, widget.house.id, noteCtrl.text.trim());
              noteCtrl.clear();
            },
            child: const Text('Save Note'),
          ),
        ],
      ),
    );
  }
}
