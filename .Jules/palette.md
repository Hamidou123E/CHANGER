## 2026-02-25 - Password Visibility and Persistent Labeling
**Learning:** In Flutter, providing both a `labelText` and a `hintText` ensures that users retain context after they start typing, while the `hintText` provides helpful examples. Additionally, a password visibility toggle with a descriptive tooltip is a standard expectation for secure input that significantly improves usability and accessibility.
**Action:** Always check for password fields without toggles and forms with only hint text; convert StatelessWidgets to StatefulWidgets to manage these local UI states effectively.
