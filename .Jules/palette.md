## 2025-05-14 - [Confirmation for Destructive Actions]
**Learning:** Destructive actions like deleting an event should always require a confirmation step to prevent accidental data loss. This is a critical micro-UX pattern for reliability.
**Action:** Implement `showDialog` with an `AlertDialog` for any 'Delete' or 'Remove' buttons in the interface.

## 2025-05-14 - [Icon Consistency]
**Learning:** Using consistent and semantically correct icons (e.g., `Icons.email` for email fields instead of generic `Icons.person`) improves immediate field recognition.
**Action:** Audit form fields to ensure prefix icons match the data type being collected.
