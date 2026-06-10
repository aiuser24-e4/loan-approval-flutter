// TODO: this model has problems for Lab 1 to fix

class LoanDecision {
  final String applicantId;
  final String status;
  final double? interestRate;
  final String reason;

  // Missing: fromJson factory constructor
  // Missing: const constructor

  LoanDecision({
    required this.applicantId,
    required this.status,
    this.interestRate,
    required this.reason,
  });
}
