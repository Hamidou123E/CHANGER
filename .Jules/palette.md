## 2025-02-25 - [Flutter Web Verification & Password Visibility]
**Learning:** For Flutter Web automated verification with Playwright, direct hashed URL navigation (e.g., `/#/Login`) and substantial wait times (>40s) are necessary due to the CanvasKit engine's loading characteristics. Adding a `tooltip` to an `IconButton` automatically provides a semantic label for screen readers in Flutter, making it an efficient way to enhance accessibility for icon-only buttons.
**Action:** Use direct URL navigation in Playwright for Flutter Web. Always provide tooltips for interactive icons.
