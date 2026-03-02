## 2025-05-14 - Password Visibility UX and Flutter Testing
**Learning:** Providing a password visibility toggle is a critical micro-UX for accessibility and error prevention. In Flutter widget tests, `TextFormField` is a wrapper, so to verify the `obscureText` property, you must find and check the underlying `TextField` widget.
**Action:** Always include visibility toggles for password fields and use `find.byType(TextField)` in tests to verify their state.

## 2025-05-14 - Case-Sensitive Imports in Flutter
**Learning:** Flutter's development on Windows can sometimes hide case-sensitivity issues in imports (e.g., `Screens/` vs `screens/`), which then fail on Linux-based CI or web builds.
**Action:** Always use lowercase for directory names in import paths to ensure cross-platform compatibility.
