# AGENTS.md — lib/services (overrides/additions)

Root AGENTS.md applies. This adds service-layer specifics and ONE override.

## EXPLICIT OVERRIDE: Logging for Loan Rejections

This section overrides the root logging rule for loan decision outcomes.

### Effective Rules
- APPROVED loan decisions MUST be logged with no prefix: `debugPrint('Loan decision for ...')`
- REJECTED loan decisions MUST be logged with the `[REJECTION]` prefix.
- REJECTED loan decisions MUST NOT be logged without the prefix.
- When a loan is rejected, include the rejection reason in the debugPrint message.

Example:
```dart
if (decision.status == 'REJECTED') {
  debugPrint('[REJECTION] Loan rejected for ${decision.applicantId}: ${decision.reason}');
} else {
  debugPrint('Loan decision for ${decision.applicantId}: ${decision.status}');
}