import 'package:flutter/material.dart';
import '../models/remittance.dart';

class RemittanceItem extends StatelessWidget {
  final Remittance remittance;

  const RemittanceItem({super.key, required this.remittance});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('${remittance.sender} → ${remittance.recipient}'),
      subtitle: Text(
        '${remittance.currency} ${remittance.amount.toStringAsFixed(2)}',
      ),
      trailing: Text(
        _formatDate(remittance.createdAt),
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    final d = dt;
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }
}
