## 2023-10-27 - [Event Deletion Confirmation]
**Learning:** Destructive actions like deleting an event must have a confirmation dialog to prevent accidental data loss. Using French-localized labels ('Annuler', 'Supprimer') maintains consistency with the app's language. Styling the confirm button with red text provides a clear visual warning.
**Action:** Always implement confirmation dialogs for destructive actions in Flutter using `showDialog` and `AlertDialog`.
