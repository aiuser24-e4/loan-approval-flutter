import '../models/loan_decision.dart';

/// Abstract sealed class representing different states of loan evaluation.
/// Used with [ValueNotifier] to manage loading, success, and error states for UI.
sealed class LoanState {
  const LoanState();
}

/// Initial state before any loan evaluation has occurred.
class LoanStateInitial extends LoanState {
  const LoanStateInitial();
}

/// Loading state while loan evaluation is in progress.
class LoanStateLoading extends LoanState {
  const LoanStateLoading();
}

/// Success state after successful loan evaluation.
/// Contains the decision returned from the evaluation.
class LoanStateSuccess extends LoanState {
  /// The loan decision result.
  final LoanDecision decision;

  const LoanStateSuccess(this.decision);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoanStateSuccess &&
          runtimeType == other.runtimeType &&
          decision == other.decision;

  @override
  int get hashCode => decision.hashCode;
}

/// Error state when loan evaluation fails.
/// Contains the error message describing what went wrong.
class LoanStateError extends LoanState {
  /// The error message describing the failure.
  final String message;

  const LoanStateError(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoanStateError &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => message.hashCode;
}
