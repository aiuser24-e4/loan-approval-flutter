class LoanRequest {
  final String applicantId;
  final double requestedAmount;
  final int creditScore;
  final double annualIncome;
  final String employmentStatus;

  const LoanRequest({
    required this.applicantId,
    required this.requestedAmount,
    required this.creditScore,
    required this.annualIncome,
    required this.employmentStatus,
  });

  Map<String, dynamic> toJson() => {
    'applicantId': applicantId,
    'requestedAmount': requestedAmount,
    'creditScore': creditScore,
    'annualIncome': annualIncome,
    'employmentStatus': employmentStatus,
  };
}
