## 2025-05-14 - Password Visibility Toggle UX
**Learning:** Adding a password visibility toggle is a high-impact micro-UX improvement that reduces user frustration during login by allowing input verification. In Flutter, this requires converting the form to a StatefulWidget or using a specialized builder.
**Action:** Always include a visibility toggle for password fields in entry forms. Use `Icons.visibility` and `Icons.visibility_off` with appropriate tooltips for accessibility.

## 2025-05-14 - Case-Sensitive Imports in Flutter
**Learning:** Flutter analyzer on some environments might not catch case-sensitivity issues in imports (e.g., `Screens/` vs `screens/`), but they cause build failures on case-sensitive file systems (Linux) and break the ability to use `const` constructors if the types are seen as different.
**Action:** Strictly follow lowercase directory naming for `lib/screens/` and verify imports during every analysis pass.
