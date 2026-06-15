import '../models/eligibility_summary.dart';

/// Abstract sealed class representing different states of eligibility checking.
/// Used with [ValueNotifier] to manage loading, success, and error states for UI.
sealed class EligibilityState {
  const EligibilityState();
}

/// Initial state before any eligibility check has occurred.
class EligibilityStateInitial extends EligibilityState {
  const EligibilityStateInitial();
}

/// Loading state while eligibility check is in progress.
class EligibilityStateLoading extends EligibilityState {
  const EligibilityStateLoading();
}

/// Success state after successful eligibility check.
/// Contains the eligibility summary returned from the API.
class EligibilityStateSuccess extends EligibilityState {
  /// The eligibility summary result.
  final EligibilitySummary summary;

  const EligibilityStateSuccess(this.summary);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EligibilityStateSuccess &&
          runtimeType == other.runtimeType &&
          summary == other.summary;

  @override
  int get hashCode => summary.hashCode;
}

/// Error state when eligibility check fails.
/// Contains the error message describing what went wrong.
class EligibilityStateError extends EligibilityState {
  /// The error message describing the failure.
  final String message;

  const EligibilityStateError(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EligibilityStateError &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => message.hashCode;
}
