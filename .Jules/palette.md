## 2026-05-19 - [Reliable Flutter Visibility Toggle Testing]
**Learning:** When testing password visibility toggles in Flutter, finding the `TextFormField` widget directly to check `obscureText` can fail because that property is often internal to the form field's state or the underlying `EditableText`. Finding the `EditableText` widget is a more reliable way to verify the current obfuscation state.
**Action:** Use `find.byType(EditableText)` in widget tests to accurately assert on the `obscureText` status of password fields.
