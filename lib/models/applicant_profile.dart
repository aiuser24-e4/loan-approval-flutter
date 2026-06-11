class ApplicantProfile {
  final String applicantId;
  final String fullName;
  final String panNumber;
  final String emailAddress;
  final String mobileNumber;
  final double? netWorth;
  final int? dependents;

  ApplicantProfile({
    required this.applicantId,
    required this.fullName,
    required this.panNumber,
    required this.emailAddress,
    required this.mobileNumber,
    this.netWorth,
    this.dependents,
  });

  // Missing: fromJson, toJson, validate()
}
