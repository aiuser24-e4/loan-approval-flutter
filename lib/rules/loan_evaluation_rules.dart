import '../models/loan_request.dart';
import '../models/loan_decision.dart';

/// Pure Dart class for evaluating loan eligibility based on credit score.
/// Contains all business logic for local loan evaluation without HTTP calls.
/// This class has zero Flutter imports and zero HTTP dependencies.
class LoanEvaluationRules {
  const LoanEvaluationRules();

  /// Evaluates a loan request locally based on credit score rules.
  ///
  /// Returns a [LoanDecision] with the following rules:
  /// - creditScore >= 750: APPROVED at 7.5% interest rate
  /// - creditScore 600-749: APPROVED at 12.0% interest rate
  /// - creditScore < 600: REJECTED with reason
  ///
  /// Parameters:
  ///   - request: The [LoanRequest] to evaluate
  ///
  /// Returns:
  ///   A [LoanDecision] containing the approval status, interest rate (if approved),
  ///   and reason for the decision.
  LoanDecision evaluateLocally(LoanRequest request) {
    final creditScore = request.creditScore;

    if (creditScore >= 750) {
      return LoanDecision(
        applicantId: request.applicantId,
        status: 'APPROVED',
        interestRate: 7.5,
        reason: 'Excellent credit score. Interest rate: 7.5%',
      );
    } else if (creditScore >= 600 && creditScore < 750) {
      return LoanDecision(
        applicantId: request.applicantId,
        status: 'APPROVED',
        interestRate: 12.0,
        reason: 'Good credit score. Interest rate: 12.0%',
      );
    } else {
      return LoanDecision(
        applicantId: request.applicantId,
        status: 'REJECTED',
        interestRate: null,
        reason:
            'Credit score is below minimum threshold (600). Please improve your credit score.',
      );
    }
  }
}
