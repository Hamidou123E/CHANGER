## 2025-05-14 - [Confirmation Patterns for Destructive Actions]
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog (e.g., AlertDialog) to prevent accidental data loss and improve user confidence.
**Action:** Always implement a 'showDialog' pattern for any button that triggers irreversible data deletion.
