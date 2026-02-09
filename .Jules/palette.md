## 2023-10-27 - Confirmation for Destructive Actions
**Learning:** Adding a confirmation dialog for destructive actions like event deletion is a fundamental micro-UX improvement that prevents accidental data loss and reduces user frustration. In Flutter, 'showDialog' with 'AlertDialog' is the standard way to implement this.
**Action:** Always check for destructive actions (delete, reset, etc.) and ensure they are preceded by a confirmation step.

## 2023-10-27 - Accessibility for Icon Buttons
**Learning:** Icon-only buttons are inaccessible to screen readers if they lack semantic labels. Adding 'tooltip' to 'IconButton' and 'semanticLabel' to the nested 'Icon' improves both accessibility and discoverability.
**Action:** Ensure all 'IconButton' widgets have a descriptive 'tooltip' and their child 'Icon' has a 'semanticLabel'.
