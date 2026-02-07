## 2023-10-27 - [Action Safety and Accessibility]
**Learning:** Destructive actions like deletion should always have a confirmation dialog to prevent accidental data loss. Icon-only buttons (like theme toggles) must have tooltips for accessibility and to provide context to the user.
**Action:** Always check for destructive 'pop' actions and missing tooltips on icon buttons during UX audits.

## 2023-10-27 - [Flutter Case Sensitivity]
**Learning:** Import paths in Flutter are case-sensitive on some systems (like Linux). Using inconsistent casing (e.g., 'Screens' vs 'screens') leads to compilation failures in CI/CD or test environments.
**Action:** Consistently use lowercase for directory names in import paths as per project convention.
