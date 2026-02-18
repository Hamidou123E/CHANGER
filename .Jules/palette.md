## 2026-02-18 - [Password Visibility Toggle & Form Labeling]
**Learning:** Adding a password visibility toggle is a standard expectation in modern authentication flows, and providing a persistent `labelText` alongside a `hintText` significantly improves accessibility and user context.
**Action:** Always check for missing visibility toggles on sensitive fields and ensure all inputs have proper labels (not just placeholders).

## 2026-02-18 - [Case-Sensitive Imports in Flutter]
**Learning:** Flutter development on case-insensitive systems (like Windows/macOS) can lead to broken builds on case-sensitive systems (like Linux) if import paths don't match the actual filename casing.
**Action:** Consistently use lowercase for directory names in import paths (e.g., `screens` instead of `Screens`) to ensure cross-platform compatibility.

## 2026-02-18 - [Repository Hygiene & pubspec.lock]
**Learning:** Running standard Flutter commands like `flutter test` or `flutter analyze` can automatically update `pubspec.lock`, introducing unrelated dependency changes.
**Action:** Always revert changes to `pubspec.lock` unless explicitly requested or necessary for the task, especially when trying to maintain a small PR footprint.
