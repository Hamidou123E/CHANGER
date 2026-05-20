## 2026-05-20 - [Password Visibility Toggle]
**Learning:** Reliable widget testing for password visibility toggles involves finding the `EditableText` widget (e.g., via `find.byType(EditableText).last`) to verify the `obscureText` state.
**Action:** Use `find.byType(EditableText).last` in widget tests to target the password field when multiple fields are present.
