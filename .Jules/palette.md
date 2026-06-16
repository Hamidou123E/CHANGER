## 2025-05-14 - [Confirmation Dialogs for Destructive Actions]
**Learning:** Destructive actions like deleting an event should always be preceded by a confirmation dialog to prevent accidental data loss and improve user safety.
**Action:** Implement `showDialog` with an `AlertDialog` for any button that performs a non-reversible delete operation.
