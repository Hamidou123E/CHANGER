## 2026-02-16 - Form Field Accessibility in Flutter
**Learning:** In Flutter, `hintText` disappears when the user starts typing, potentially causing loss of context. Using `labelText` provides a persistent label that floats, which is superior for both general UX and accessibility.
**Action:** Prefer `labelText` or a combination of `labelText` and `hintText` for all form fields to maintain user context.
