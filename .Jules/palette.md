# Palette Journal - Critical UX Learnings

## 2025-05-15 - Confirmation pattern for destructive actions
**Learning:** High-impact destructive actions, such as deleting an event, should always require an explicit confirmation from the user to prevent accidental data loss.
**Action:** Implement `AlertDialog` for all delete buttons or similar irreversible actions, ensuring the confirmation button is visually distinct (e.g., red text).
