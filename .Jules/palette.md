## 2023-10-27 - [Destructive Action Confirmation]
**Learning:** Destructive actions like deleting an event should always be preceded by a confirmation dialog to prevent accidental data loss and improve user confidence.
**Action:** Always check for delete buttons or other destructive interactions and ensure they have an AlertDialog or similar confirmation mechanism.

## 2023-10-27 - [Case-sensitive Imports in Flutter]
**Learning:** Flutter projects on case-sensitive file systems (like Linux) will fail to compile if import paths don't match the case of the directory/file names, even if they work on macOS/Windows.
**Action:** Consistently use lowercase for directory names in imports (e.g., 'screens/') and verify the actual directory structure.
