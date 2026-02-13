## 2025-02-13 - Confirmation Dialog for Destructive Actions
**Learning:** Destructive actions, such as deleting an event, should always be preceded by a confirmation dialog (e.g., AlertDialog) to prevent accidental data loss. Using a contrasting color (like red) for the destructive action button in the dialog further improves the UX by highlighting the consequence of the choice.
**Action:** Always implement confirmation dialogs for deletions or other irreversible actions.

## 2025-02-13 - Targeted Widget Testing for UI Verification
**Learning:** For verifying UI improvements on screens that are currently difficult to reach in the main application flow (e.g., requires login or specific data state), writing and running targeted Flutter widget tests is an efficient and reliable alternative to manual or end-to-end verification.
**Action:** Use `testWidgets` to verify specific UI components and interactions when the full application flow is complex to automate.
