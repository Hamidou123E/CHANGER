## 2024-10-25 - Confirmation Dialogs for Destructive Actions
**Learning:** Adding a confirmation dialog for destructive actions (like event deletion) significantly reduces user anxiety and prevents accidental data loss. In Flutter, using `showDialog` with `AlertDialog` is the standard way to implement this, and ensuring the action button is visually distinct (e.g., `Colors.red`) helps communicate the consequence.
**Action:** Always implement confirmation dialogs for any action that cannot be easily undone, using clear French labels for this project.
