## 2025-02-12 - Password Visibility and Accessible Theme Toggles
**Learning:** Password fields without a visibility toggle can frustrate users who cannot verify their input. Additionally, icon-only buttons like theme toggles require explicit tooltips or ARIA labels to be accessible to screen readers and mouse users.
**Action:** Always implement a password visibility toggle using a `StatefulWidget` and provide descriptive `tooltip` values for all `IconButton` components to enhance micro-UX and accessibility.
