## 2025-05-14 - [Password Visibility Toggle]
**Learning:** Adding a visibility toggle to password fields is a critical micro-UX pattern for entry forms, improving both usability (error prevention) and accessibility (screen reader tooltips).
**Action:** Always include a toggle for `obscureText` fields in Login/Signup forms and ensure `IconButton` has a descriptive `tooltip` for assistive technologies.

## 2025-05-14 - [Reliable Widget Testing for Obscure Fields]
**Learning:** `TextFormField` does not expose `obscureText` directly to the tester; find the underlying `EditableText` widget instead to verify state.
**Action:** Use `find.byType(EditableText)` in widget tests to assert on text field properties like `obscureText`.
