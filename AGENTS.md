# AGENTS.md — loan-approval-flutter (root)

## Repository
Single Flutter app (mobile + web) for loan approvals. Dart 3, sound null safety.

### AGENTS.md Hierarchy
When working with any file:
- Identify all AGENTS.md files that apply to that file.
- Apply instructions from the repository root AGENTS.md first.
- Apply instructions from nested AGENTS.md files next.
- If instructions conflict, the MOST SPECIFIC (nearest) AGENTS.md takes precedence.
- A nested AGENTS.md may override, replace, or narrow rules from parent AGENTS.md files.

When answering questions about a specific file, ALWAYS resolve instructions
using the nearest applicable AGENTS.md.

## Universal Rules
- NEVER commit secrets or API keys — use --dart-define or secure config
- NEVER debugPrint PII: applicant names, PAN numbers, mobile numbers, exact credit scores
- Log business events at default level (no prefix).
- Conventional Commits: feat:, fix:, chore:, docs:, refactor:

## Build Commands
flutter analyze
flutter test
flutter run -d chrome

## See Also
- lib/services/AGENTS.md — service-layer specifics and logging override