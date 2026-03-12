## 2025-02-11 - [Confirmation for Destructive Actions]
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog to prevent accidental data loss and improve user confidence.
**Action:** Implement AlertDialogs for all delete or reset operations across the app. Use a robust navigation pattern by capturing the NavigatorState before showing the dialog to avoid 'looking up a deactivated widget' errors during sequential pops.
