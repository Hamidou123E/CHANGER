## 2025-05-14 - [Confirmation Dialog for Destructive Actions]
**Learning:** Destructive actions like event deletion should always have a confirmation dialog in French to match the app's localization and prevent accidental data loss.
**Action:** Use `showDialog` with an `AlertDialog` before proceeding with `Navigator.pop` in deletion methods.
