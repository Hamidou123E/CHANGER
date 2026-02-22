## 2026-02-22 - [Form Accessibility & Password UX]
**Learning:** Providing persistent labels (`labelText`) alongside example hints (`hintText`) significantly improves form context, especially when fields are populated. Additionally, a password visibility toggle is a critical UX expectation that improves accessibility and prevents login frustration on mobile.
**Action:** Always include `labelText` in `TextFormField` and implement a visibility toggle for obscure fields by default.
