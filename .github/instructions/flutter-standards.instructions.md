---
applyTo: "lib/**/*.dart"
---
# Flutter/Dart Standards

- Dart 3 with sound null safety. All types must be null-safe.
- NEVER use dynamic — declare the proper type or use generics.
- NEVER use print() — use debugPrint() with import 'package:flutter/foundation.dart'.
- const constructors on widgets and models where all fields are final.
- fromJson(Map<String, dynamic> json) factory on all model classes.
- toJson() method returning Map<String, dynamic> on all model classes.
- HTTP: check statusCode != 200 → throw Exception before parsing body.
- Async: always try/catch in service methods. Rethrow as typed exceptions.
- Widget build methods: extract sub-widgets to private methods or const widgets.
- Named parameters with required keyword for all constructor parameters.
- Dart doc (///) on all public classes and public methods.