/// Model representing the eligibility summary for a loan applicant.
///
/// Contains the applicant's eligibility status, credit score requirements,
/// and a descriptive message about their eligibility.
class EligibilitySummary {
  /// Whether the applicant is eligible for a loan.
  final bool eligible;

  /// The minimum credit score required for eligibility.
  final int minimumCreditScore;

  /// The applicant's current credit score.
  final int applicantScore;

  /// A descriptive message explaining the eligibility result.
  final String message;

  /// Creates an [EligibilitySummary] with the given fields.
  const EligibilitySummary({
    required this.eligible,
    required this.minimumCreditScore,
    required this.applicantScore,
    required this.message,
  });

  /// Deserializes an [EligibilitySummary] from JSON.
  factory EligibilitySummary.fromJson(Map<String, dynamic> json) {
    return EligibilitySummary(
      eligible: json['eligible'] as bool,
      minimumCreditScore: json['minimumCreditScore'] as int,
      applicantScore: json['applicantScore'] as int,
      message: json['message'] as String,
    );
  }

  /// Serializes this [EligibilitySummary] to JSON.
  Map<String, dynamic> toJson() => {
    'eligible': eligible,
    'minimumCreditScore': minimumCreditScore,
    'applicantScore': applicantScore,
    'message': message,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EligibilitySummary &&
          runtimeType == other.runtimeType &&
          eligible == other.eligible &&
          minimumCreditScore == other.minimumCreditScore &&
          applicantScore == other.applicantScore &&
          message == other.message;

  @override
  int get hashCode =>
      eligible.hashCode ^
      minimumCreditScore.hashCode ^
      applicantScore.hashCode ^
      message.hashCode;
}
