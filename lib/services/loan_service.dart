import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/loan_decision.dart';
import '../models/loan_request.dart';

class LoanService {
  static const String _baseUrl = 'http://localhost:3001/api/loans';

  Future<LoanDecision> evaluate(LoanRequest request) async {
    debugPrint('Evaluating loan for: ${request.applicantId}');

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
    return LoanDecision.fromJson(json);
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
}
