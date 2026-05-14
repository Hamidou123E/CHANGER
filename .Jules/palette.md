## 2026-05-14 - [Event Deletion Confirmation]
**Learning:** Destructive actions like event deletion should always have a confirmation dialog in the user's primary language to prevent accidental data loss. Visual cues, such as red text for the destructive action, help users distinguish it from the "cancel" action.
**Action:** Always wrap destructive `onPressed` logic in a `showDialog` with localized confirmation and distinct action styling.
