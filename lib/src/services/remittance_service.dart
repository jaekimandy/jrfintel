import 'dart:async';
import '../models/remittance.dart';

/// A small mock service. Replace with real REST calls using `http` later.
class RemittanceService {
  final List<Remittance> _store = [];

  RemittanceService() {
    // seed some data
    _store.addAll(
      List.generate(3, (i) {
        return Remittance(
          id: 'r${i + 1}',
          sender: 'Alice ${i + 1}',
          recipient: 'Bob ${i + 1}',
          amount: 100.0 * (i + 1),
          currency: 'USD',
          createdAt: DateTime.now().subtract(Duration(days: i * 2)),
        );
      }),
    );
  }

  Future<List<Remittance>> fetchRemittances() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_store);
  }

  Future<Remittance> createRemittance(Remittance r) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newR = r.copyWith(
      id: 'r${_store.length + 1}',
      createdAt: DateTime.now(),
    );
    _store.insert(0, newR);
    return newR;
  }

  // Example REST skeleton using http package (commented) for future integration
  // Future<List<Remittance>> fetchRemittancesFromApi() async {
  //   final resp = await http.get(Uri.parse('https://api.example.com/remittances'));
  //   final data = jsonDecode(resp.body) as List;
  //   return data.map((e) => Remittance.fromJson(e)).toList();
  // }
}
