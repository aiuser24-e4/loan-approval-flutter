# AGENTS.md — loan-approval-flutter

## App Overview
Flutter 3.x mobile and web application for retail banking loan approvals.
Dart 3 with sound null safety enabled.
Communicates with a REST backend at http://localhost:3001/api/loans.

## Build Commands
  flutter analyze               # static analysis
  flutter test                  # unit and widget tests
  flutter run -d chrome         # run in browser
  flutter build web             # production web build
  flutter build apk             # Android build

## Architecture Rules
- UI: StatelessWidget and StatefulWidget with const constructors where possible.
- State management: setState for local state, Provider or Riverpod for shared state.
- Services: plain Dart classes, not widgets. No BuildContext in services.
- Models: immutable classes with const constructors, fromJson factory, toJson method.
- HTTP: use the http package. NEVER use dio unless explicitly requested.

## Coding Standards
- NEVER use print() — use debugPrint() from flutter/foundation.dart.
- NEVER use dynamic type — use explicit types or generics.
- All async methods must handle errors: try/catch or Future.catchError.
- All HTTP calls: check statusCode before parsing body.
- const constructors on all model classes that have only final fields.
- Dart doc comments (///) on all public methods and classes.
- fromJson and toJson on every model class that goes over the network.
- Use named parameters for constructors with more than 2 parameters.

## Domain
- LoanRequest: applicantId, requestedAmount, creditScore, annualIncome, employmentStatus
- LoanDecision: applicantId, status (APPROVED/REJECTED), interestRate (double?), reason
- LoanDecision must have: const constructor, fromJson factory, toJson method
- Employment Status: SALARIED | SELF_EMPLOYED | UNEMPLOYED | RETIRED