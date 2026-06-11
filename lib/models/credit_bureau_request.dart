class CreditBureauRequest {
  final String panNumber;
  final String bureauName;
  final String consentToken;

  const CreditBureauRequest({
    required this.panNumber,
    required this.bureauName,
    required this.consentToken,
  });

  // Missing: fromJson, toJson, validate()
}
