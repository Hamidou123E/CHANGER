## 2025-05-15 - [Password Visibility Toggle]
**Learning:** Adding a password visibility toggle is a high-impact micro-UX improvement that reduces login friction. In Flutter, this requires converting the form to a `StatefulWidget` to manage the `obscureText` property.
**Action:** Always include localized tooltips ('Afficher/Masquer le mot de passe') for toggle buttons to ensure accessibility for screen reader users.

## 2025-05-15 - [Flutter Web Verification]
**Learning:** Playwright visual verification for Flutter Web can be unreliable due to CanvasKit rendering (often resulting in blank screenshots). Functional verification via `testWidgets` is more reliable for asserting UI state changes.
**Action:** Prioritize `testWidgets` for component-level UX logic verification when visual screenshots fail.
