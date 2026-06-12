class LoanAmendment {
  final String applicationId;
  final double newRequestedAmount;
  final String reason;

  const LoanAmendment({
    required this.applicationId,
    required this.newRequestedAmount,
    required this.reason,
  });

  /// Creates a [LoanAmendment] from a JSON map.
  factory LoanAmendment.fromJson(Map<String, dynamic> json) {
    return LoanAmendment(
      applicationId: json['applicationId'] as String,
      newRequestedAmount: (json['newRequestedAmount'] as num).toDouble(),
      reason: json['reason'] as String,
    );
  }

  /// Converts this [LoanAmendment] to a JSON map with snake_case keys.
  Map<String, dynamic> toJson() => {
        'application_id': applicationId,
        'new_requested_amount': newRequestedAmount,
        'reason': reason,
      };

  /// Validates the model and returns a list of error messages.
  /// An empty list means the model is valid.
  List<String> validate() {
    final errors = <String>[];

    if (newRequestedAmount < 10000 || newRequestedAmount > 5000000) {
      errors.add('newRequestedAmount must be between 10000 and 5000000');
    }

    return errors;
  }
}
