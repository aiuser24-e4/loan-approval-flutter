import 'package:flutter/material.dart';
import 'screens/loan_form_screen.dart';

void main() => runApp(const LoanApprovalApp());

class LoanApprovalApp extends StatelessWidget {
  const LoanApprovalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loan Approval',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const LoanFormScreen(),
    );
  }
}
