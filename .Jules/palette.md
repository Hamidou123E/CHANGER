## 2025-01-24 - Destructive Action Confirmation
**Learning:** Destructive actions like deleting an event should always be preceded by a confirmation dialog to prevent accidental data loss and improve user confidence.
**Action:** Implement `showDialog` with clear "Annuler" and "Supprimer" (in red) actions for any destructive operation.

## 2025-01-24 - Flutter Navigator State and Dialogs
**Learning:** When closing a dialog and navigating back from a screen simultaneously, capture the `NavigatorState` before popping the dialog to avoid 'looking up a deactivated widget' errors.
**Action:** Use `final navigator = Navigator.of(context)` before calling `Navigator.pop(context)` to close the dialog.
