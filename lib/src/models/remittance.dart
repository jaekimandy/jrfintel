class Remittance {
  final String id;
  final String sender;
  final String recipient;
  final double amount;
  final String currency;
  final DateTime createdAt;

  Remittance({
    required this.id,
    required this.sender,
    required this.recipient,
    required this.amount,
    required this.currency,
    required this.createdAt,
  });

  Remittance copyWith({
    String? id,
    String? sender,
    String? recipient,
    double? amount,
    String? currency,
    DateTime? createdAt,
  }) {
    return Remittance(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      recipient: recipient ?? this.recipient,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
