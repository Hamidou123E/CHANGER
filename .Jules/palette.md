## 2025-05-15 - Destructive Actions Confirmation
**Learning:** Destructive actions like event deletion should always be guarded by a confirmation dialog to prevent accidental data loss. In Flutter, capturing the `NavigatorState` before showing the dialog ensures a robust return to the previous screen.
**Action:** Always implement `showDialog` with an `AlertDialog` for delete buttons, and use `final navigator = Navigator.of(context)` before calling `pop` twice.
