## 2024-12-03 - [Destructive Action Confirmation]
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog to prevent accidental data loss. Using a red text style for the "Supprimer" button helps clearly distinguish the destructive action.
**Action:** Always implement a confirmation dialog (e.g., `AlertDialog`) before proceeding with destructive UI actions.

## 2024-12-03 - [Sequential Navigation After Confirmation]
**Learning:** When navigating back after a dialog confirmation (e.g., sequential pops), capturing the `NavigatorState` robustly using `final navigator = Navigator.of(context)` before the pops prevents errors related to using a deactivated widget's context.
**Action:** Use `final navigator = Navigator.of(context)` before calling multiple pops in a row within a dialog's action handler.
