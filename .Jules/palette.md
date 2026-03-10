## 2025-05-14 - Password Visibility and Accessibility in Forms
**Learning:** In mobile applications, providing a password visibility toggle is a critical usability feature that allows users to verify their input, reducing errors. Additionally, using `labelText` in `TextFormField` ensures that context remains even after the user starts typing, which is essential for both accessibility (screen readers) and cognitive load.
**Action:** Always include a visibility toggle for password fields and prefer `labelText` over only `hintText` in Flutter forms.
