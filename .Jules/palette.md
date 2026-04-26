# Palette Journal 🎨

## 2025-05-15 - Destructive Action Confirmation
**Learning:** Destructive actions like deleting an event should always be guarded by a confirmation dialog to prevent accidental data loss. Using a contrasting color (like red) for the "Delete" action in the dialog helps users recognize the severity of the action.
**Action:** Implement `showDialog` with an `AlertDialog` for all irreversible delete operations, ensuring clear "Cancel" and "Confirm" (destructive) paths.
