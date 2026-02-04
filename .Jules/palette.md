## 2025-05-14 - [Theme Consistency and Accessibility Patterns]
**Learning:** Hardcoded colors (like `Colors.black`) in text styles and icon themes break dark mode support. Using `Theme.of(context).brightness` is essential for manual color switching when theme inheritance isn't enough. Additionally, `tooltip` in Flutter is the primary way to provide both hover feedback on web and semantics labels for screen readers on icon-only buttons.
**Action:** Always check for hardcoded colors when implementing theme-aware UI and ensure all `IconButton` widgets have a `tooltip`.
