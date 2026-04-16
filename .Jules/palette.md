## 2025-05-14 - Password Visibility Toggle Pattern
**Learning:** Adding a password visibility toggle as a suffix icon in `TextFormField` significantly improves UX by allowing users to verify their input. Using localized `tooltip` attributes on the `IconButton` ensures the interactive element is accessible to screen readers.
**Action:** Always include a visibility toggle for password fields and ensure it has descriptive tooltips ("Afficher..." / "Masquer...").

## 2025-05-14 - Case-Sensitive Import Pitfalls
**Learning:** Flutter projects can have inconsistent casing in imports (e.g., `Screens/` vs `screens/`) which causes compilation failures on case-sensitive file systems (Linux) even if it works on case-insensitive ones (macOS/Windows).
**Action:** Standardize on lowercase directory names for all internal imports and verify with `flutter analyze` on a Linux environment.
