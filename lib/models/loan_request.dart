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

  /// Creates a [LoanRequest] from a JSON map.
  factory LoanRequest.fromJson(Map<String, dynamic> json) {
    return LoanRequest(
      applicantId: json['applicantId'] as String,
      requestedAmount: (json['requestedAmount'] as num).toDouble(),
      creditScore: json['creditScore'] as int,
      annualIncome: (json['annualIncome'] as num).toDouble(),
      employmentStatus: json['employmentStatus'] as String,
    );
  }

  /// Converts this [LoanRequest] to a JSON map with snake_case keys.
  Map<String, dynamic> toJson() => {
        'applicant_id': applicantId,
        'requested_amount': requestedAmount,
        'credit_score': creditScore,
        'annual_income': annualIncome,
        'employment_status': employmentStatus,
      };

  /// Validates the model and returns a list of error messages.
  /// An empty list means the model is valid.
  List<String> validate() {
    final errors = <String>[];

    if (applicantId.isEmpty) {
      errors.add('applicantId must not be empty');
    }

    if (creditScore < 300 || creditScore > 900) {
      errors.add('creditScore must be between 300 and 900');
    }

    return errors;
  }
}
