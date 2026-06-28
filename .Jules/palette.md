## 2026-06-28 - LoginForm UX Enhancements
**Learning:** Reliable widget testing for password visibility toggles involves finding the `EditableText` widget (e.g., via `find.byType(EditableText).last`) to verify the `obscureText` state, as `TextFormField` itself does not expose this getter to the tester.
**Action:** Use `find.byType(EditableText)` for verifying text field states like `obscureText` in future widget tests.
