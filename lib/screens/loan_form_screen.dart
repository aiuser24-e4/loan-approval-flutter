import 'package:flutter/material.dart';
import '../models/loan_request.dart';
import '../services/loan_service.dart';
import '../services/eligibility_service.dart';
import '../state/eligibility_state_notifier.dart';
import 'widgets/eligibility_summary_card.dart';

class LoanFormScreen extends StatefulWidget {
  const LoanFormScreen({super.key});

  @override
  State<LoanFormScreen> createState() => _LoanFormScreenState();
}

class _LoanFormScreenState extends State<LoanFormScreen> {
  final _service = LoanService();
  final _eligibilityService = EligibilityService();
  late final EligibilityStateNotifier _eligibilityNotifier;
  final _applicantIdController = TextEditingController();
  final _creditScoreController = TextEditingController();
  String? _result;

  @override
  void initState() {
    super.initState();
    _eligibilityNotifier = EligibilityStateNotifier(_eligibilityService);
  }

  @override
  void dispose() {
    _eligibilityNotifier.dispose();
    _applicantIdController.dispose();
    _creditScoreController.dispose();
    super.dispose();
  }

  Future<void> _evaluate() async {
    final applicantId = _applicantIdController.text;
    if (applicantId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an Applicant ID')),
      );
      return;
    }

    // Fetch eligibility summary
    await _eligibilityNotifier.fetchEligibility(applicantId);

    // Evaluate loan
    final request = LoanRequest(
      applicantId: applicantId,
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
        child: SingleChildScrollView(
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
              ElevatedButton(
                onPressed: _evaluate,
                child: const Text('Evaluate'),
              ),
              EligibilitySummaryCard(notifier: _eligibilityNotifier),
              if (_result != null) ...[
                const SizedBox(height: 16),
                Text(_result!, style: const TextStyle(fontSize: 18)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
