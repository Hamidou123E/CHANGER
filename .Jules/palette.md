## 2025-01-24 - Destructive Action Confirmation
**Learning:** Destructive actions like deleting an event should always be protected by a confirmation dialog to prevent accidental data loss. Using clear, color-coded actions (e.g., a red 'Supprimer' button) helps users understand the consequences.
**Action:** Implement `showDialog` with explicit 'Annuler' and 'Supprimer' actions for any irreversible operations.

## 2025-01-24 - Case-Sensitive Import Management
**Learning:** Flutter import paths are case-sensitive on some operating systems (like Linux) and in CI environments. Inconsistent casing between the file system and import statements (e.g., `Screens/` vs `screens/`) causes build failures.
**Action:** Always use lowercase directory names in import paths to ensure cross-platform compatibility.
