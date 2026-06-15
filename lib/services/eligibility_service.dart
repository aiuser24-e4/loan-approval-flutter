import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/eligibility_summary.dart';

/// Service for fetching eligibility summaries from the backend API.
///
/// Communicates with GET /api/loans/{applicantId}/eligibility-summary endpoint.
class EligibilityService {
  static const String _baseUrl = 'http://localhost:3001/api/loans';

  /// Fetches the eligibility summary for the given [applicantId].
  ///
  /// Returns an [EligibilitySummary] parsed from the API response.
  /// Throws [http.ClientException] if the request fails or the server
  /// returns a non-200 status code.
  Future<EligibilitySummary> fetchEligibility(String applicantId) async {
    debugPrint('Fetching eligibility summary for: $applicantId');

    final response = await http.get(
      Uri.parse('$_baseUrl/$applicantId/eligibility-summary'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw http.ClientException(
        'Failed to fetch eligibility summary: ${response.statusCode}',
        Uri.parse('$_baseUrl/$applicantId/eligibility-summary'),
      );
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return EligibilitySummary.fromJson(json);
  }
}
