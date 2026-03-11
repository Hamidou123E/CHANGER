## 2025-03-05 - Confirmation for Destructive Actions
**Learning:** Destructive actions like event deletion should always be preceded by an explicit confirmation dialog to prevent accidental data loss and improve user trust.
**Action:** Implement 'AlertDialog' with clear 'ANNULER' and 'SUPPRIMER' actions for any destructive UI interaction.

## 2025-03-05 - Import Case Sensitivity in Flutter
**Learning:** Flutter analyzer is case-sensitive regarding package imports. Mixing 'Screens/' and 'screens/' can cause build failures in some environments despite working in others.
**Action:** Always use lowercase for directory names in import paths to maintain consistency and avoid cross-platform build issues.
