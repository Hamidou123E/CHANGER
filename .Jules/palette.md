## 2025-05-14 - [Confirmation Dialogs for Destructive Actions]
**Learning:** Destructive actions like deleting an event should always require user confirmation to prevent accidental data loss and improve user confidence. In Flutter, capturing the `NavigatorState` before showing the dialog is a robust pattern to handle sequential pops safely.
**Action:** Always implement `AlertDialog` for delete/reset actions. Use `final navigator = Navigator.of(context)` before `showDialog` to ensure safe navigation after the dialog is dismissed.
