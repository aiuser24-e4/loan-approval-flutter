import 'package:flutter_test/flutter_test.dart';
import 'package:loan_approval_flutter/models/loan_decision.dart';
import 'package:loan_approval_flutter/models/loan_request.dart';
import 'package:loan_approval_flutter/services/loan_service.dart';
import 'package:loan_approval_flutter/state/loan_state.dart';
import 'package:loan_approval_flutter/state/loan_state_notifier.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'loan_state_notifier_test.mocks.dart';

@GenerateMocks([LoanService])
void main() {
  group('LoanStateNotifier', () {
    late MockLoanService mockLoanService;
    late LoanStateNotifier notifier;

    setUp(() {
      mockLoanService = MockLoanService();
      notifier = LoanStateNotifier(mockLoanService);
    });

    tearDown(() {
      notifier.dispose();
    });

    test('initial state is LoanStateInitial', () {
      expect(notifier.value, isA<LoanStateInitial>());
    });

    test('state transitions to LoanStateLoading during evaluate()', () async {
      final request = LoanRequest(
        applicantId: 'app_001',
        requestedAmount: 100000,
        creditScore: 750,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final mockDecision = LoanDecision(
        applicantId: 'app_001',
        status: 'APPROVED',
        interestRate: 7.5,
        reason: 'Good credit score',
      );

      when(
        mockLoanService.evaluate(request),
      ).thenAnswer((_) async => mockDecision);

      // Start the evaluation
      final evaluateFuture = notifier.evaluate(request);

      // At this moment, the state should be loading
      expect(notifier.value, isA<LoanStateLoading>());

      // Wait for evaluation to complete
      await evaluateFuture;

      // After completion, state should be success
      expect(notifier.value, isA<LoanStateSuccess>());
    });

    test('state is LoanStateSuccess on successful evaluate()', () async {
      final request = LoanRequest(
        applicantId: 'app_002',
        requestedAmount: 100000,
        creditScore: 650,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final mockDecision = LoanDecision(
        applicantId: 'app_002',
        status: 'APPROVED',
        interestRate: 12.0,
        reason: 'Good credit score',
      );

      when(
        mockLoanService.evaluate(request),
      ).thenAnswer((_) async => mockDecision);

      await notifier.evaluate(request);

      expect(notifier.value, isA<LoanStateSuccess>());
      final successState = notifier.value as LoanStateSuccess;
      expect(successState.decision, mockDecision);
      expect(successState.decision.status, 'APPROVED');
    });

    test('state is LoanStateError on service exception', () async {
      final request = LoanRequest(
        applicantId: 'app_003',
        requestedAmount: 100000,
        creditScore: 550,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      when(
        mockLoanService.evaluate(request),
      ).thenThrow(Exception('Network error'));

      await notifier.evaluate(request);

      expect(notifier.value, isA<LoanStateError>());
      final errorState = notifier.value as LoanStateError;
      expect(errorState.message, contains('Network error'));
    });

    test('successful decision is preserved in state', () async {
      final request = LoanRequest(
        applicantId: 'app_004',
        requestedAmount: 150000,
        creditScore: 800,
        annualIncome: 1000000,
        employmentStatus: 'SELF_EMPLOYED',
      );

      final mockDecision = LoanDecision(
        applicantId: 'app_004',
        status: 'APPROVED',
        interestRate: 7.5,
        reason: 'Excellent credit score',
      );

      when(
        mockLoanService.evaluate(request),
      ).thenAnswer((_) async => mockDecision);

      await notifier.evaluate(request);

      final successState = notifier.value as LoanStateSuccess;
      expect(successState.decision.applicantId, 'app_004');
      expect(successState.decision.interestRate, 7.5);
    });

    test('notifier is listenable and notifies on state change', () async {
      final request = LoanRequest(
        applicantId: 'app_005',
        requestedAmount: 100000,
        creditScore: 700,
        annualIncome: 800000,
        employmentStatus: 'SALARIED',
      );

      final mockDecision = LoanDecision(
        applicantId: 'app_005',
        status: 'APPROVED',
        interestRate: 12.0,
        reason: 'Good credit score',
      );

      when(
        mockLoanService.evaluate(request),
      ).thenAnswer((_) async => mockDecision);

      var notifyCount = 0;
      notifier.addListener(() {
        notifyCount++;
      });

      await notifier.evaluate(request);

      // Should have been notified at least twice: once for loading, once for success
      expect(notifyCount, greaterThanOrEqualTo(2));
    });
  });
}
