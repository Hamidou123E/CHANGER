## 2025-05-14 - Confirmation for Destructive Actions
**Learning:** Destructive actions like deleting an event should always require user confirmation to prevent accidental data loss and improve overall UI safety.
**Action:** Implement `showDialog` with clear "Cancel" and "Confirm" (visually distinct) actions for any delete or reset functionality.

**Learning:** When performing multiple navigation pops (e.g., closing a dialog and the underlying screen), capturing `Navigator.of(context)` before the first pop prevents "looking up a deactivated widget" errors.
**Action:** Use `final navigator = Navigator.of(context); navigator.pop(); navigator.pop();` pattern.
