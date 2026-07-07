## 2025-05-15 - Password Visibility Toggle UX
**Learning:** Adding a visibility toggle to password fields is a critical micro-UX pattern that improves accessibility and prevents user frustration. In Flutter, implementing this requires converting `StatelessWidget` to `StatefulWidget`, which increases line count.
**Action:** Use `IconButton` with semantic icons (`visibility`/`visibility_off`) and provide clear tooltips ("Afficher"/"Masquer") for screen readers. To stay under PR line limits, prioritize core forms like `LoginForm`.

## 2025-05-15 - Flutter Web Verification
**Learning:** Playwright screenshots of Flutter Web often result in blank images due to CanvasKit rendering.
**Action:** Rely on dedicated Flutter widget tests (`testWidgets`) for functional verification of UI state (like `obscureText`) when visual verification fails.
