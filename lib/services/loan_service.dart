import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/loan_decision.dart';
import '../models/loan_request.dart';

class LoanService {
  static const String _baseUrl = 'http://localhost:3001/api/loans';

  // TODO: this service has problems for Lab 1 to fix

  Future<LoanDecision> evaluate(LoanRequest request) async {
    print('Evaluating loan for: ${request.applicantId}'); // bad practice

    final response = await http.post(
      Uri.parse('$_baseUrl/evaluate'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );

    // Missing: error handling for non-200 responses
    final json = jsonDecode(response.body) as Map<String, dynamic>;

    return LoanDecision(
      applicantId: json['applicantId'] as String,
      status: json['status'] as String,
      interestRate: json['interestRate'] as double?,
      reason: json['reason'] as String,
    );
  }
}
