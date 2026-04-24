## 2026-04-24 - [Confirmation Dialog for Destructive Actions]
**Learning:** Destructive actions like event deletion should always require a confirmation dialog to prevent accidental data loss, especially when the button is easily accessible in a detail view.
**Action:** Implement `showDialog` with a clear "Annuler" and a highlighted "Supprimer" button for all destructive operations.
