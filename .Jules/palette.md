## 2025-10-27 - Confirmation for Destructive Actions
**Learning:** Destructive actions like event deletion should always be guarded by a confirmation dialog to prevent accidental data loss and improve user confidence. In Flutter, using `showDialog` with `AlertDialog` is a standard and effective way to implement this.
**Action:** Always implement a confirmation dialog for any irreversible or destructive user action.

## 2025-10-27 - Consistent Iconography
**Learning:** Users rely on standard visual affordances. Using a 'person' icon for an email field can be confusing when an 'email' icon is more representative and consistent with other forms in the same app.
**Action:** Audit form fields to ensure icons match the expected input type and are consistent across the application.
