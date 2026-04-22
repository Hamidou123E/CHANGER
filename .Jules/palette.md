## 2025-05-15 - [Confirmation Dialogs for Destructive Actions]
**Learning:** Destructive actions like event deletion should always be guarded by a confirmation dialog to prevent accidental data loss. This is a critical micro-UX pattern for user safety.
**Action:** Always implement `showDialog` with clear "Annuler" and "Confirm" (styled as dangerous) actions for any irreversible operations.

## 2025-05-15 - [Navigator State Capture]
**Learning:** When performing sequential pops (closing a dialog and then the underlying screen), capturing the `NavigatorState` before the dialog opens (using `final navigator = Navigator.of(context)`) ensures robust navigation even after the initial context might be considered deactivated or changed.
**Action:** Capture `Navigator.of(context)` into a local variable before opening dialogs that will result in multiple navigation steps.
