## 2026-04-17 - Confirmation Dialog for Destructive Actions
**Learning:** Destructive actions like deleting an event should always require user confirmation to prevent accidental data loss. This is a critical safety net in UX.
**Action:** Use `showDialog` with an `AlertDialog` providing clear "Annuler" and "Supprimer" (styled as dangerous) actions.

## 2026-04-17 - Flutter Deprecation Warnings Caution
**Learning:** Flutter analyzer might suggest property replacements (like `activeThumbColor` for `activeColor` or `initialValue` for `value` in `DropdownButtonFormField`) that might not be directly compatible or available in the current SDK version despite being suggested.
**Action:** Always verify compilation and analysis after applying suggested deprecation fixes. If they cause errors, stick to the standard properties until the SDK or widget supports the new ones properly.
