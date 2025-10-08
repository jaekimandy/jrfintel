import 'package:flutter/foundation.dart';
import '../models/remittance.dart';
import '../services/remittance_service.dart';

class RemittanceProvider extends ChangeNotifier {
  final RemittanceService _service = RemittanceService();
  List<Remittance> _items = [];
  bool _loading = false;

  List<Remittance> get items => _items;
  bool get loading => _loading;

  RemittanceProvider() {
    load();
  }

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    try {
      _items = await _service.fetchRemittances();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> add(Remittance r) async {
    _loading = true;
    notifyListeners();
    try {
      final created = await _service.createRemittance(r);
      _items = [created, ..._items];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
