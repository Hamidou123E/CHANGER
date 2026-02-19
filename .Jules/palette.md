## 2026-02-19 - Flutter Accessibility: Tooltips and Semantic Labels
**Learning:** In Flutter, providing a `tooltip` to an `IconButton` automatically sets the semantic label for the button. Adding an additional `semanticLabel` to the inner `Icon` widget is redundant and can cause screen readers to announce the label twice, leading to a poorer user experience.
**Action:** Always prefer `IconButton.tooltip` for accessibility and only add `semanticLabel` to the `Icon` if it's not wrapped in a widget that already provides one.
