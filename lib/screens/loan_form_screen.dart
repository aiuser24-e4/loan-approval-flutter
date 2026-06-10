import 'package:flutter/material.dart';
import '../models/loan_request.dart';
import '../services/loan_service.dart';

class LoanFormScreen extends StatefulWidget {
  const LoanFormScreen({super.key});

  @override
  State<LoanFormScreen> createState() => _LoanFormScreenState();
}

class _LoanFormScreenState extends State<LoanFormScreen> {
  final _service = LoanService();
  final _applicantIdController = TextEditingController();
  final _creditScoreController = TextEditingController();
  String? _result;

  Future<void> _evaluate() async {
    final request = LoanRequest(
      applicantId: _applicantIdController.text,
      requestedAmount: 100000,
      creditScore: int.tryParse(_creditScoreController.text) ?? 0,
      annualIncome: 800000,
      employmentStatus: 'SALARIED',
    );
    final decision = await _service.evaluate(request);
    setState(() => _result = '${decision.status} - ${decision.reason}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loan Approval')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _applicantIdController,
              decoration: const InputDecoration(labelText: 'Applicant ID'),
            ),
            TextField(
              controller: _creditScoreController,
              decoration: const InputDecoration(labelText: 'Credit Score'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _evaluate, child: const Text('Evaluate')),
            if (_result != null) ...[
              const SizedBox(height: 16),
              Text(_result!, style: const TextStyle(fontSize: 18)),
            ],
          ],
        ),
      ),
    );
  }
}
