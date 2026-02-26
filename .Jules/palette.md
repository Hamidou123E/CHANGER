# Palette's Journal - Critical UX/Accessibility Learnings

## 2025-05-15 - [Destructive Action Confirmation]
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog (e.g., AlertDialog) to prevent accidental data loss. This is especially important in mobile interfaces where tap targets can be close and accidental taps are frequent.
**Action:** When implementing any 'Delete' or other destructive functionality, always wrap the actual action in a confirmation dialog.

## 2025-05-15 - [Double Navigator Pop on Confirmation]
**Learning:** When implementing navigation following a dialog confirmation, ensure 'Navigator.pop' is called correctly for both the dialog and the screen to avoid redundant or missing transitions.
**Action:** In a dialog's success action, call `Navigator.pop(context)` twice to close both the dialog and the current detail/edit screen if the action's result is meant to take the user back.
