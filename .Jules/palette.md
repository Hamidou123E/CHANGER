## 2025-05-15 - Event Deletion Confirmation
**Learning:** Destructive actions like event deletion should always have a confirmation dialog to prevent accidental data loss. In Flutter, using `showDialog` with a clear "Annuler" (Cancel) and a visually distinct (e.g., red) "Supprimer" (Delete) button provides a safer UX.
**Action:** Always implement confirmation dialogs for destructive actions. Ensure 'Annuler' is the default/non-destructive action and 'Supprimer' is clearly marked as destructive.
