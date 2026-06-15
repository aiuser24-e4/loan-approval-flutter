import 'package:flutter/foundation.dart';
import '../models/eligibility_summary.dart';
import '../services/eligibility_service.dart';
import '../state/eligibility_state.dart';

/// Manages eligibility checking state using [ValueNotifier].
///
/// Orchestrates the flow: HTTP request → state update.
/// Transitions through [EligibilityStateLoading], [EligibilityStateSuccess], or [EligibilityStateError].
/// Caches results by applicantId; fetches fresh when applicantId changes.
class EligibilityStateNotifier extends ValueNotifier<EligibilityState> {
  /// The service used to fetch eligibility via HTTP.
  final EligibilityService _eligibilityService;

  /// Cache of eligibility summaries keyed by applicantId.
  final Map<String, EligibilitySummary> _cache = {};

  /// The last applicantId that was fetched or requested.
  String? _lastApplicantId;

  /// Creates a new [EligibilityStateNotifier] with the given [EligibilityService].
  /// Initial state is [EligibilityStateInitial].
  EligibilityStateNotifier(this._eligibilityService)
    : super(const EligibilityStateInitial());

  /// Fetches eligibility summary for the given [applicantId].
  ///
  /// If [applicantId] is already cached, returns the cached result immediately.
  /// If [applicantId] differs from [_lastApplicantId], invalidates cache and fetches fresh.
  /// Sets state to [EligibilityStateLoading] while the HTTP request is in progress.
  /// On success, sets state to [EligibilityStateSuccess] with the returned summary.
  /// On error (HTTP failure, network error, etc.), sets state to [EligibilityStateError].
  ///
  /// Parameters:
  ///   - applicantId: The applicant ID to fetch eligibility for.
  Future<void> fetchEligibility(String applicantId) async {
    try {
      // If same applicantId and cached, return cached result
      if (_lastApplicantId == applicantId && _cache.containsKey(applicantId)) {
        debugPrint('Returning cached eligibility for: $applicantId');
        value = EligibilityStateSuccess(_cache[applicantId]!);
        return;
      }

      // New applicantId or not cached: fetch fresh
      _lastApplicantId = applicantId;
      value = const EligibilityStateLoading();
      final summary = await _eligibilityService.fetchEligibility(applicantId);
      _cache[applicantId] = summary;
      value = EligibilityStateSuccess(summary);
    } catch (e) {
      value = EligibilityStateError(e.toString());
    }
  }
}
