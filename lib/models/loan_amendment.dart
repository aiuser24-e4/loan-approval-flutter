class LoanAmendment {
  final String applicationId;
  final double newRequestedAmount;
  final String reason;

  const LoanAmendment({
    required this.applicationId,
    required this.newRequestedAmount,
    required this.reason,
  });

  // Missing: fromJson, toJson, validate()
}
