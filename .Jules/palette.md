## 2025-05-15 - Password Visibility Toggle UX
**Learning:** Adding a password visibility toggle improves UX and accessibility, especially when accompanied by descriptive tooltips in the user's language (e.g., French in this app). To stay under the 50-line PR limit in Flutter, converting only necessary widgets (like `LoginForm`) to `StatefulWidget` is preferred over creating separate reusable components or converting the whole app.
**Action:** Use `IconButton` with `tooltip` and `obscureText` toggle for a compact and accessible implementation.

## 2025-05-15 - Flutter Web Verification
**Learning:** Playwright can struggle with Flutter Web's CanvasKit renderer, often producing blank screenshots or failing to find text. `testWidgets` (Flutter's native testing framework) is significantly more reliable for verifying UI state and interactivity.
**Action:** Prioritize `testWidgets` for functional verification of Flutter UI components.
