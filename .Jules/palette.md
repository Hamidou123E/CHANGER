## 2026-02-05 - Confirmation for Destructive Actions
**Learning:** Adding a confirmation dialog for destructive actions like 'delete' is a critical UX pattern that prevents accidental data loss and increases user confidence. In Flutter, `showDialog` with an `AlertDialog` is the standard way to implement this.
**Action:** Always check for destructive buttons (Delete, Reset, Clear) and ensure they have a confirmation step.

## 2026-02-05 - Accessibility for Icon-only Buttons
**Learning:** Icon-only buttons (like theme toggles or search icons) are inaccessible to screen readers and confusing for some users without labels. In Flutter, the `tooltip` property of `IconButton` serves both as a visual hint and a semantic label for accessibility.
**Action:** Every `IconButton` should have a descriptive `tooltip`.

## 2026-02-05 - Case-sensitive Imports in Flutter
**Learning:** Flutter imports are case-sensitive on some platforms (like Linux). Using inconsistent casing (e.g., `Screens` vs `screens`) leads to build failures in CI environments.
**Action:** Always use lowercase for directory names in import paths to maintain consistency.
