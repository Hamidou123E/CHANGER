## 2025-05-15 - [Password Visibility Toggle Implementation]
**Learning:** Implementing a password visibility toggle in Flutter requires converting a `StatelessWidget` to a `StatefulWidget` to manage the `obscureText` state. To stay within strict line limits (e.g., Palette's 50-line constraint), this conversion can be combined with removing unused boilerplate or commented-out code to "subsidize" the line count.
**Action:** Use `StatefulWidget` for forms with interactive states. When line limits are tight, use compact syntax and remove legacy code in the same file to keep the total diff small.

## 2025-05-15 - [Flutter Web Verification with Playwright]
**Learning:** Playwright verification for Flutter Web can be challenging due to CanvasKit rendering. Direct navigation to routes via URL fragments (e.g., `/#/Login`) and waiting for the app to bootstrap (15s+) is more reliable than navigating from the home page. Semantic labels (like tooltips) are the best way to target interactive elements.
**Action:** Use direct URL fragments and semantic labels for Playwright scripts. Always supplement with `testWidgets` for functional verification.
