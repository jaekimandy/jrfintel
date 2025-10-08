import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/remittance_provider.dart';
import '../widgets/remittance_item.dart';
import '../widgets/remittance_form.dart';
import '../models/remittance.dart';

class RemittanceListScreen extends StatelessWidget {
  const RemittanceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RemittanceProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Remittances'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: provider.load),
        ],
      ),
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : provider.items.isEmpty
          ? const Center(child: Text('No remittances yet'))
          : ListView.separated(
              itemCount: provider.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, idx) {
                final item = provider.items[idx];
                return RemittanceItem(remittance: item);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await showDialog<Map<String, dynamic>>(
            context: context,
            builder: (c) => const RemittanceFormDialog(),
          );
          if (result != null) {
            // create remittance
            provider.add(
              // simple mapping; id & createdAt set by service
              // ignore: prefer_const_constructors
              Remittance(
                id: '',
                sender: result['sender'] as String,
                recipient: result['recipient'] as String,
                amount: double.parse(result['amount'] as String),
                currency: result['currency'] as String,
                createdAt: DateTime.now(),
              ),
            );
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('New'),
      ),
    );
  }
}
