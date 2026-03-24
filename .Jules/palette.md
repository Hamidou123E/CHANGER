## 2025-01-24 - Destructive Action Confirmation
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog (e.g., AlertDialog) to prevent accidental data loss and improve user confidence.
**Action:** Always implement a confirmation step for any action that cannot be easily undone.

## 2025-01-24 - Robust Navigation State Management
**Learning:** When navigating after a dialog confirmation (like a sequential pop), it's safer to use a captured Navigator state or `this.context` to avoid "looking up a deactivated widget" errors if the original context is invalidated.
**Action:** Capture `final navigator = Navigator.of(context)` or use `this.context` carefully in asynchronous or multi-step navigation flows.
