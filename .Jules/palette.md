## 2026-05-09 - Event Deletion Confirmation
**Learning:** Destructive actions like deleting an event should always require user confirmation to prevent accidental data loss and improve user confidence. French-localized dialogs ('Supprimer l'évènement') maintain consistency with the app's primary language.
**Action:** Always implement a confirmation dialog for destructive operations. In Flutter, `showDialog` with `AlertDialog` is the standard pattern.
