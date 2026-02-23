## 2026-02-23 - [Password Visibility and Persistent Context]
**Learning:** In Flutter, using 'hintText' alone for form fields is insufficient for accessibility and persistent context, as the hint disappears once the user starts typing. Combining 'labelText' with a specific 'hintText' (e.g., an example format) provides better guidance. Additionally, implementing a visibility toggle for password fields is a high-impact micro-UX improvement that significantly reduces user frustration during login/signup.

**Action:** Always include both 'labelText' and 'hintText' in form fields, and ensure password fields have a toggleable visibility icon with an appropriate tooltip for screen readers.
