import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/providers/remittance_provider.dart';
import 'src/screens/remittance_list_screen.dart';

void main() {
  runApp(const RemitApp());
}

class RemitApp extends StatelessWidget {
  const RemitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RemittanceProvider(),
      child: MaterialApp(
        title: 'Remittance Demo',
        theme: ThemeData.from(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        ),
        home: const RemittanceListScreen(),
      ),
    );
  }
}
