# Palette's Journal - Critical UX/Accessibility Learnings

## 2025-05-14 - Destructive Action Confirmation
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog to prevent accidental data loss. This is especially important in mobile contexts where fat-fingering is common.
**Action:** Implement `showDialog` with clear 'Annuler' and 'Supprimer' actions for all delete operations.

## 2025-05-14 - Form Field Accessibility
**Learning:** Using `labelText` in `TextFormField` ensures that the field's purpose remains visible even after the user starts typing, unlike `hintText`. Adding a password visibility toggle improves UX by allowing users to verify their input without compromising security.
**Action:** Standardize `TextFormField` to include both `labelText` and `hintText`, and implement visibility toggles for sensitive fields.
