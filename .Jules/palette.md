## 2025-05-15 - Confirmation Dialogs for Destructive Actions
**Learning:** Destructive actions such as deleting an event must be gated behind a confirmation dialog to prevent accidental data loss and improve user safety.
**Action:** Always implement a `showDialog` with a clear confirmation prompt and distinctive (e.g., red) action buttons for any permanent deletion.

## 2025-05-15 - Case-Sensitive Import Paths
**Learning:** Flutter projects can fail to build on case-sensitive systems (like Linux) if import paths don't match the directory structure exactly (e.g., `Screens` vs `screens`).
**Action:** Standardize all import paths to use lowercase directory names as per the filesystem structure.
