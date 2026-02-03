## 2025-05-14 - [Password Visibility Toggle Pattern]
**Learning:** Adding a password visibility toggle is a high-impact micro-UX improvement. In Flutter, this requires converting a `StatelessWidget` to a `StatefulWidget` to manage the `_isPasswordVisible` state. Using `IconButton` in the `suffixIcon` of `InputDecoration` is the standard way to implement this.
**Action:** Always check for password fields in auth forms and ensure they have a visibility toggle and appropriate accessibility labels/tooltips.

## 2025-05-14 - [Accessibility with Input Labels]
**Learning:** `hintText` in Flutter inputs disappears once the user starts typing, which can lead to a loss of context. `labelText` (Material Design labels) remains visible as a floating label, improving accessibility and UX.
**Action:** Prefer `labelText` or a combination of both over just `hintText` for form fields.

## 2025-05-14 - [Flutter Web Case Sensitivity]
**Learning:** Import paths in Flutter are case-sensitive on some systems (like Linux/Docker) but not others (like macOS/Windows). This can lead to broken builds in CI or other environments.
**Action:** Always use consistent lowercase for directory names in import paths (e.g., 'screens' instead of 'Screens').
