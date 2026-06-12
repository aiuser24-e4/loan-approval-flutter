import 'package:flutter/foundation.dart';
import '../models/loan_request.dart';
import '../state/loan_state.dart';
import '../services/loan_service.dart';

/// Manages loan evaluation state using [ValueNotifier].
/// 
/// Orchestrates the flow: validation → HTTP request → state update.
/// Transitions through [LoanStateLoading], [LoanStateSuccess], or [LoanStateError].
class LoanStateNotifier extends ValueNotifier<LoanState> {
  /// The service used to evaluate loans via HTTP.
  final LoanService _loanService;

  /// Creates a new [LoanStateNotifier] with the given [LoanService].
  /// Initial state is [LoanStateInitial].
  LoanStateNotifier(this._loanService) : super(const LoanStateInitial());

  /// Evaluates a loan request and updates the internal state.
  ///
  /// Sets state to [LoanStateLoading] while the HTTP request is in progress.
  /// On success, sets state to [LoanStateSuccess] with the returned decision.
  /// On error (HTTP failure, network error, etc.), sets state to [LoanStateError].
  ///
  /// Parameters:
  ///   - request: The [LoanRequest] to evaluate
  Future<void> evaluate(LoanRequest request) async {
    try {
      value = const LoanStateLoading();
      final decision = await _loanService.evaluate(request);
      value = LoanStateSuccess(decision);
    } catch (e) {
      value = LoanStateError(e.toString());
    }
  }
}
