## 2025-05-15 - Confirmation Pattern for Destructive Actions
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog (e.g., AlertDialog) to prevent accidental data loss. Using contrasting colors (like red for 'Supprimer') helps users understand the consequence of the action.
**Action:** Always wrap direct deletion logic in a `showDialog` with clear 'Cancel' and 'Confirm' options.

## 2025-05-15 - Case-Sensitive Import Paths in Flutter
**Learning:** Flutter development on different OSs (macOS/Windows vs Linux) can lead to broken builds if import paths don't match the exact file system casing (e.g., `Screens/` vs `screens/`).
**Action:** Consistently use lowercase for directory names in imports to ensure cross-platform compatibility.
