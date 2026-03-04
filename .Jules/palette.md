## 2025-05-14 - [Confirmation Patterns & Robust Navigation]
**Learning:** Destructive actions like deleting data should always be protected by a confirmation dialog to prevent accidental loss. When using sequential `Navigator.pop` calls (one for the dialog, one for the screen), always capture the `NavigatorState` before the first pop to ensure the second pop is executed on a valid state.
**Action:** Use `final navigator = Navigator.of(context)` before showing an `AlertDialog` if you intend to pop the underlying screen upon confirmation.

## 2025-05-14 - [Case-Sensitive Imports in Flutter]
**Learning:** Flutter import paths are case-sensitive on some platforms (like Linux/CI). Inconsistent casing (e.g., `Screens` vs `screens`) can lead to compilation errors in CI even if it works locally on case-insensitive systems.
**Action:** Always verify that import paths exactly match the directory structure on disk, favoring lowercase for consistency.
