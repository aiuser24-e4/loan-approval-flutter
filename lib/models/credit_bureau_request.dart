class CreditBureauRequest {
  final String panNumber;
  final String bureauName;
  final String consentToken;
  const CreditBureauRequest({
    required this.panNumber,
    required this.bureauName,
    required this.consentToken,
  });

  /// Creates a [CreditBureauRequest] from a JSON map.
  factory CreditBureauRequest.fromJson(Map<String, dynamic> json) {
    return CreditBureauRequest(
      panNumber: json['panNumber'] as String,
      bureauName: json['bureauName'] as String,
      consentToken: json['consentToken'] as String,
    );
  }

  /// Converts this [CreditBureauRequest] to a JSON map with snake_case keys.
  Map<String, dynamic> toJson() => {
        'pan_number': panNumber,
        'bureau_name': bureauName,
        'consent_token': consentToken,
      };

  /// Validates the model and returns a list of error messages.
  /// An empty list means the model is valid.
  List<String> validate() {
    final errors = <String>[];

    final panReg = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    if (!panReg.hasMatch(panNumber)) {
      errors.add('panNumber is invalid');
    }

    const allowed = ['CIBIL', 'EXPERIAN', 'CRIF'];
    if (!allowed.contains(bureauName)) {
      errors.add('bureauName must be one of: CIBIL, EXPERIAN, CRIF');
    }

    if (consentToken.isEmpty) {
      errors.add('consentToken must not be empty');
    }

    return errors;
  }
}
