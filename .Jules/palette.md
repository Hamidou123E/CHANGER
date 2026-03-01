# Palette's Journal - Critical Learnings Only

## 2025-05-14 - Destructive Action Confirmation
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog (e.g., AlertDialog) to prevent accidental data loss. This is a crucial micro-UX and accessibility pattern that improves user confidence and system reliability.
**Action:** Implement confirmation dialogs for all destructive UI actions, using clear language and distinct visual cues (like red text for the "Delete" action).

## 2025-05-14 - Navigation after Dialogs
**Learning:** When performing multiple pops following a dialog confirmation (e.g., closing the dialog and the current screen), it's more robust to capture the `NavigatorState` from the context before the first pop to avoid issues with unmounted or deactivated contexts.
**Action:** Use `final NavigatorState navigator = Navigator.of(context);` before performing multiple `navigator.pop()` calls.
