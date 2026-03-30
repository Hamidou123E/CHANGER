## 2025-05-15 - Confirmation for Destructive Actions
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog (e.g., AlertDialog) to prevent accidental data loss and improve user confidence.
**Action:** Implement `showDialog` with a clear "Annuler" and "Supprimer" (distinguished by color) choice for any permanent deletion in the app.
