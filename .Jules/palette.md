## 2025-05-15 - Double-pop Pattern for Dialog Navigations
**Learning:** In Flutter, when a destructive action is confirmed via a dialog, it's often desirable to return the user to the previous list view. This requires a "double-pop" pattern (one for the dialog, one for the detail screen), but it must be handled carefully to avoid using a deactivated context.
**Action:** Use `Navigator.pop(context)` for the dialog and then `Navigator.pop(parentContext)` or ensure the detail screen's `context` is still valid before popping it.
