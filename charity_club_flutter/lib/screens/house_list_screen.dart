import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/house_provider.dart';
import '../widgets/payment_status_chip.dart';
import 'house_detail_screen.dart';
import 'house_form_screen.dart';

class HouseListScreen extends StatefulWidget {
  const HouseListScreen({super.key});

  @override
  State<HouseListScreen> createState() => _HouseListScreenState();
}

class _HouseListScreenState extends State<HouseListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HouseProvider>().fetchHouses(context.read<AuthProvider>().token!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final p = context.watch<HouseProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Houses')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search houses'),
              onChanged: (v) {
                setState(() => p.query = v);
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(label: const Text('All'), selected: p.filter == 'all', onSelected: (_) => setState(() => p.filter = 'all')),
              const SizedBox(width: 6),
              ChoiceChip(label: const Text('Paid'), selected: p.filter == 'paid', onSelected: (_) => setState(() => p.filter = 'paid')),
              const SizedBox(width: 6),
              ChoiceChip(label: const Text('Unpaid'), selected: p.filter == 'unpaid', onSelected: (_) => setState(() => p.filter = 'unpaid')),
            ],
          ),
          Expanded(
            child: p.loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: p.filteredHouses.length,
                    itemBuilder: (_, i) {
                      final h = p.filteredHouses[i];
                      return Card(
                        child: ListTile(
                          title: Text('${h.houseId} - ${h.ownerName}'),
                          subtitle: Text(h.address),
                          trailing: PaymentStatusChip(paid: h.paymentStatus),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HouseDetailScreen(house: h))),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: auth.userRole == 'admin'
          ? FloatingActionButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HouseFormScreen())),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
