import 'package:flutter_test/flutter_test.dart';
import 'package:loan_approval_flutter/models/loan_request.dart';
import 'package:loan_approval_flutter/rules/loan_evaluation_rules.dart';

void main() {
  group('LoanEvaluationRules', () {
    const rules = LoanEvaluationRules();

    test('creditScore >= 750 results in APPROVED at 7.5% interest', () {
      final request = LoanRequest(
        applicantId: 'app_001',
        requestedAmount: 100000,
        creditScore: 750,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final decision = rules.evaluateLocally(request);

      expect(decision.status, 'APPROVED');
      expect(decision.interestRate, 7.5);
      expect(decision.reason, contains('7.5%'));
    });

    test('creditScore 600-749 results in APPROVED at 12.0% interest', () {
      final request = LoanRequest(
        applicantId: 'app_002',
        requestedAmount: 100000,
        creditScore: 650,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final decision = rules.evaluateLocally(request);

      expect(decision.status, 'APPROVED');
      expect(decision.interestRate, 12.0);
      expect(decision.reason, contains('12.0%'));
    });

    test('creditScore < 600 results in REJECTED', () {
      final request = LoanRequest(
        applicantId: 'app_003',
        requestedAmount: 100000,
        creditScore: 550,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final decision = rules.evaluateLocally(request);

      expect(decision.status, 'REJECTED');
      expect(decision.interestRate, isNull);
      expect(decision.reason, contains('below minimum threshold'));
    });

    test('creditScore 749 (boundary) results in APPROVED at 12.0%', () {
      final request = LoanRequest(
        applicantId: 'app_004',
        requestedAmount: 100000,
        creditScore: 749,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final decision = rules.evaluateLocally(request);

      expect(decision.status, 'APPROVED');
      expect(decision.interestRate, 12.0);
    });

    test('creditScore 600 (boundary) results in APPROVED at 12.0%', () {
      final request = LoanRequest(
        applicantId: 'app_005',
        requestedAmount: 100000,
        creditScore: 600,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final decision = rules.evaluateLocally(request);

      expect(decision.status, 'APPROVED');
      expect(decision.interestRate, 12.0);
    });

    test('decision applicantId matches request applicantId', () {
      final request = LoanRequest(
        applicantId: 'test_applicant_123',
        requestedAmount: 100000,
        creditScore: 700,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final decision = rules.evaluateLocally(request);

      expect(decision.applicantId, 'test_applicant_123');
    });
  });
}
