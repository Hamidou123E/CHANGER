## 2026-06-06 - Add Confirmation Dialog for Destructive Actions
**Learning:** Destructive actions like event deletion should always prompt for confirmation to prevent accidental data loss. This is a fundamental micro-UX pattern that improves user safety.
**Action:** Always check for destructive buttons (Delete, Reset, etc.) and ensure they are wrapped in a confirmation flow (dialog, snackbar with undo, etc.).
