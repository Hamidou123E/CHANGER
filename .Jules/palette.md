## 2025-05-14 - [Confirmation Dialogs & Flutter Deprecations]
**Learning:** Destructive actions like deleting an event should always have a confirmation dialog to prevent accidental data loss. Also, exercise caution with Flutter analyzer's deprecation suggestions (e.g., `activeThumbColor`); they might not be supported in all environments or widgets despite being suggested.
**Action:** Always implement `showDialog` for delete buttons. Verify analyzer suggestions against the target environment.
