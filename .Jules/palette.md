## 2025-05-23 - [Confirmation for Destructive Actions]
**Learning:** Destructive actions like event deletion should always be preceded by a confirmation dialog to prevent accidental data loss. In this app, using French-localized text ("Supprimer", "Annuler") maintains consistency.
**Action:** Use the `showDialog` pattern with an `AlertDialog` for all destructive actions (Delete, Reset, Logout) to ensure user safety.
