import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/loan_decision.dart';
import '../models/loan_request.dart';
import '../rules/loan_evaluation_rules.dart';

class LoanService {
  static const String _baseUrl = 'http://localhost:3001/api/loans';

  /// Validates the given [request] and, if valid, calls the evaluation API.
  ///
  /// Returns a [LoanDecision] parsed from the API response. If validation
  /// fails this method throws an [Exception] with a comma-separated list
  /// of validation errors.
  Future<LoanDecision> evaluate(LoanRequest request) async {
    debugPrint('Evaluating loan for: ${request.applicantId}');

    // Validate request before making the HTTP call.
    final errors = request.validate();
    if (errors.isNotEmpty) {
      throw Exception(errors.join(', '));
    }

    final response = await http.post(
      Uri.parse('$_baseUrl/evaluate'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode != 200) {
      throw http.ClientException(
        'Failed to evaluate loan: ${response.statusCode}',
        Uri.parse('$_baseUrl/evaluate'),
      );
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final decision = LoanDecision.fromJson(json);

    // Log the decision per lib/services/AGENTS.md
    if (decision.status == 'REJECTED') {
      debugPrint(
        '[REJECTION] Loan rejected for ${decision.applicantId}: ${decision.reason}',
      );
    } else {
      debugPrint(
        'Loan decision for ${decision.applicantId}: ${decision.status}',
      );
    }

    return decision;
  }

  Future<List<LoanDecision>> fetchLoanHistory(String applicantId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/history/$applicantId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw http.ClientException(
        'Failed to fetch loan history: ${response.statusCode}',
        Uri.parse('$_baseUrl/history/$applicantId'),
      );
    }

    final jsonList = jsonDecode(response.body) as List<dynamic>;
    return jsonList
        .cast<Map<String, dynamic>>()
        .map(LoanDecision.fromJson)
        .toList();
  }

  /// Checks if a loan request is eligible based on local evaluation rules.
  ///
  /// This uses the [LoanEvaluationRules] to determine eligibility without
  /// making an HTTP call. Returns true if the local evaluation results in
  /// an APPROVED status.
  ///
  /// Parameters:
  ///   - request: The [LoanRequest] to check
  ///
  /// Returns:
  ///   true if the request is eligible (APPROVED), false otherwise
  bool isEligible(LoanRequest request) {
    final rules = const LoanEvaluationRules();
    final decision = rules.evaluateLocally(request);
    return decision.status == 'APPROVED';
  }
}
