## 2025-10-27 - [Confirmation Dialog for Destructive Actions]
**Learning:** Implementing a confirmation dialog for destructive actions like "Delete" is a critical micro-UX pattern that prevents accidental data loss and increases user confidence.
**Action:** Always include a confirmation step for any action that cannot be easily undone, using clear "Confirm/Cancel" or "Yes/No" options with appropriate visual cues (e.g., red for the destructive action).

## 2025-10-27 - [PR Line Limits and Implementation Strategy]
**Learning:** When faced with a strict 50-line PR limit, prioritize the single most impactful UX improvement over multiple smaller ones (like tooltips or lint fixes) to ensure quality and compliance.
**Action:** Use compact syntax for UI components (like inline `showDialog` builders) to minimize the diff footprint without sacrificing functionality.
