## 2026-02-12 - Case-Sensitive Imports in Flutter
**Learning:** Inconsistent case-sensitivity in Flutter imports (e.g., `Screens` vs `screens`) can lead to compilation errors in some environments while appearing to work in others, depending on the host OS file system.
**Action:** Always use lowercase for directory names in import paths to maintain consistency and ensure builds pass on all platforms.

## 2026-02-12 - Destructive Action Confirmations
**Learning:** Destructive actions such as deleting an event must be preceded by an AlertDialog to prevent accidental data loss, improving user confidence and preventing frustration.
**Action:** Wrap any deletion logic in a confirmation dialog that provides clear 'Cancel' and 'Delete' options.
