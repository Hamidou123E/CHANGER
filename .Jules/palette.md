## 2025-05-15 - [Confirmation Dialogs for Destructive Actions]
**Learning:** Destructive actions like deleting an event should always be preceded by a confirmation dialog to prevent accidental data loss. This improves user trust and prevents frustration.
**Action:** Always implement a confirmation `AlertDialog` with clear 'Annuler' and 'Supprimer' (in red) actions when adding delete functionality. Capture the `NavigatorState` before showing the dialog to ensure reliable navigation after confirmation.
