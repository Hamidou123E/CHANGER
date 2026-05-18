## 2025-05-15 - Destructive Actions and Confirmation Dialogs
**Learning:** Destructive actions like event deletion should always be preceded by a confirmation dialog to prevent accidental data loss and provide a safety net for users. Localizing these dialogs into the application's primary language (French in this case) ensures clear communication of the consequences.
**Action:** Always implement a `showDialog` with clear "Cancel" and "Confirm" (e.g., 'Annuler' and 'Supprimer') actions when the user triggers a destructive operation.
