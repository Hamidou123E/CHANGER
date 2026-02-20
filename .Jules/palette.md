# Palette's Journal - Critical Learnings

## 2025-05-14 - [Form Accessibility & Password Visibility]
**Learning:** In Flutter `TextFormField` widgets, `labelText` should be used (in addition to or instead of `hintText`) to provide persistent context and improve accessibility for screen readers. Password visibility toggles significantly improve UX and require a `StatefulWidget` for local state management.
**Action:** Always prefer `labelText` for form fields and include visibility toggles for password inputs in onboarding flows.
