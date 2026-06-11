class LoanDecision {
  final String applicantId;
  final String status;
  final double? interestRate;
  final String reason;

  const LoanDecision({
    required this.applicantId,
    required this.status,
    this.interestRate,
    required this.reason,
  });

  factory LoanDecision.fromJson(Map<String, dynamic> json) {
    final interestRate = json['interestRate'];
    return LoanDecision(
      applicantId: json['applicantId'] as String,
      status: json['status'] as String,
      interestRate: interestRate == null
          ? null
          : (interestRate as num).toDouble(),
      reason: json['reason'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'applicantId': applicantId,
        'status': status,
        'interestRate': interestRate,
        'reason': reason,
      };
}
