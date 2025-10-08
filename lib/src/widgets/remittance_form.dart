import 'package:flutter/material.dart';

class RemittanceFormDialog extends StatefulWidget {
  const RemittanceFormDialog({super.key});

  @override
  State<RemittanceFormDialog> createState() => _RemittanceFormDialogState();
}

class _RemittanceFormDialogState extends State<RemittanceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _senderCtrl = TextEditingController();
  final _recipientCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  String _currency = 'USD';

  @override
  void dispose() {
    _senderCtrl.dispose();
    _recipientCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Remittance'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _senderCtrl,
                decoration: const InputDecoration(labelText: 'Sender'),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              TextFormField(
                controller: _recipientCtrl,
                decoration: const InputDecoration(labelText: 'Recipient'),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              TextFormField(
                controller: _amountCtrl,
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Required';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0) return 'Enter valid amount';
                  return null;
                },
              ),
              DropdownButtonFormField<String>(
                initialValue: _currency,
                items: ['USD', 'EUR', 'JPY']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _currency = v ?? 'USD'),
                decoration: const InputDecoration(labelText: 'Currency'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              Navigator.of(context).pop({
                'sender': _senderCtrl.text.trim(),
                'recipient': _recipientCtrl.text.trim(),
                'amount': _amountCtrl.text.trim(),
                'currency': _currency,
              });
            }
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
