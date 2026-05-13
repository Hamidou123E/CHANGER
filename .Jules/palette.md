## 2025-05-14 - [Event Deletion Confirmation]
**Learning:** Destructive actions like deleting an event should always require user confirmation to prevent accidental data loss. Using an `AlertDialog` with clear "Annuler" and "Supprimer" (in red) actions provides a safe and intuitive user experience.
**Action:** Implement confirmation dialogs for all destructive actions in Flutter using `showDialog` and `AlertDialog`.

## 2025-05-14 - [Flutter Web Verification]
**Learning:** Playwright screenshots of Flutter Web using the CanvasKit renderer can sometimes appear blank or fail to capture elements correctly due to the way Flutter paints to the canvas.
**Action:** Supplement Playwright visual verification with dedicated `testWidgets` tests for functional verification of UI components like dialogs.

## 2025-05-14 - [DropdownButtonFormField Deprecation]
**Learning:** The Flutter analyzer might suggest replacing `value` with `initialValue` for `DropdownButtonFormField`, but in some SDK versions (like 3.41.2), this can lead to compilation errors as `initialValue` might not be available or used differently.
**Action:** Always verify analyzer suggestions against actual compilation before committing, and prioritize build stability over fixing non-breaking deprecation warnings.
