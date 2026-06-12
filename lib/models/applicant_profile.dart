class ApplicantProfile {
  final String applicantId;
  final String fullName;
  final String panNumber;
  final String emailAddress;
  final String mobileNumber;
  final double? netWorth;
  final int? dependents;
  const ApplicantProfile({
    required this.applicantId,
    required this.fullName,
    required this.panNumber,
    required this.emailAddress,
    required this.mobileNumber,
    this.netWorth,
    this.dependents,
  });

  /// Creates an [ApplicantProfile] from a JSON map.
  factory ApplicantProfile.fromJson(Map<String, dynamic> json) {
    return ApplicantProfile(
      applicantId: json['applicantId'] as String,
      fullName: json['fullName'] as String,
      panNumber: json['panNumber'] as String,
      emailAddress: json['emailAddress'] as String,
      mobileNumber: json['mobileNumber'] as String,
      netWorth: json['netWorth'] != null
          ? (json['netWorth'] as num).toDouble()
          : null,
      dependents: json['dependents'] as int?,
    );
  }

  /// Converts this [ApplicantProfile] to a JSON map with snake_case keys.
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'applicant_id': applicantId,
      'full_name': fullName,
      'pan_number': panNumber,
      'email_address': emailAddress,
      'mobile_number': mobileNumber,
    };
    if (netWorth != null) {
      map['net_worth'] = netWorth;
    }
    if (dependents != null) {
      map['dependents'] = dependents;
    }
    return map;
  }

  /// Validates the model and returns a list of error messages.
  /// An empty list means the model is valid.
  List<String> validate() {
    final errors = <String>[];

    if (applicantId.isEmpty) {
      errors.add('applicantId must not be empty');
    }

    if (fullName.length < 2 || fullName.length > 100) {
      errors.add('fullName must be between 2 and 100 characters');
    }

    final panReg = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    if (!panReg.hasMatch(panNumber)) {
      errors.add('panNumber is invalid');
    }

    final atIndex = emailAddress.indexOf('@');
    if (atIndex <= 0 || !emailAddress.substring(atIndex).contains('.')) {
      errors.add('emailAddress is invalid');
    }

    final mobileReg = RegExp(r'^[6-9]\d{9}$');
    if (!mobileReg.hasMatch(mobileNumber)) {
      errors.add('mobileNumber is invalid');
    }

    if (dependents != null && dependents! < 0) {
      errors.add('dependents must be >= 0');
    }

    if (netWorth != null && netWorth! < 0) {
      errors.add('netWorth must be >= 0');
    }

    return errors;
  }
}
