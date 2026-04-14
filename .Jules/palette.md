## 2026-04-14 - Confirmation for Destructive Actions
**Learning:** Destructive actions like deleting an event should always be preceded by a confirmation dialog to prevent accidental data loss. Using an `AlertDialog` with clear "Annuler" and "Supprimer" (in red) actions provides a safe friction point for users.
**Action:** Implement a standard confirmation dialog pattern for all delete or irreversible operations in the app.
