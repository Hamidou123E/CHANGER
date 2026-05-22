## 2026-05-22 - Password Visibility Toggle Strategy
**Learning:** To implement a password visibility toggle in a Flutter `StatelessWidget` without blowing the 50-line PR limit, it's efficient to extract the password field into a private `StatefulWidget` within the same file. This avoids converting the entire parent widget and minimizes the diff footprint while keeping the logic encapsulated and accessible with proper tooltips.
**Action:** Use local private `StatefulWidget` components for small bits of UI-only state to keep PRs compact and focused.
