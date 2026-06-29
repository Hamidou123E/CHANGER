# Palette's Journal

## 2025-05-14 - Reliable Flutter Web Verification
**Learning:** Playwright screenshots of Flutter Web often result in blank/white screens due to CanvasKit rendering. Dedicated widget tests (`testWidgets`) provide much more reliable functional verification of UI components and state changes.
**Action:** Prioritize widget tests for verifying interactive UX improvements in Flutter, especially for state-driven UI like password toggles.

## 2025-05-14 - Import Casing Sensitivity
**Learning:** Incorrect casing in package imports (e.g., 'Screens/' instead of 'screens/') causes 'uri_does_not_exist' errors in analyzer/CI, even if the app runs locally on some OSs.
**Action:** Always run 'flutter analyze' to catch casing issues early and ensure cross-platform compatibility.
