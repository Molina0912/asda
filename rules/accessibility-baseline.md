# accessibility-baseline

## rule

**every new UI complies with WCAG AA minimum.**

## mandatory checklist

```
□ semantic html (header, nav, main, article, footer)
□ only one <h1> per page, ordered h2-h6 hierarchy
□ all images with descriptive alt (or alt="" if decorative)
□ inputs with associated <label> (for/htmlFor)
□ text/background contrast >= 4.5:1 (normal text) or 3:1 (large text)
□ complete keyboard navigation (tab, enter, esc)
□ visible focus (don't remove outline without replacing)
□ aria-label on icon-only buttons
□ correct aria roles (button, dialog, alert, etc.)
□ skip-link to main content
□ form error messages with associated aria-describedby
```

## prohibited

- `<div onclick>` instead of `<button>`
- `outline: none` without visual alternative
- color as the only indicator (red = error without text)
- placeholders as substitute for labels
- modals that don't trap focus
- autoplay with sound
- text in images without textual alternative

## critical components

| component    | requirements                                               |
| ------------ | ---------------------------------------------------------- |
| modal/dialog | focus trap, esc closes, aria-modal, restore focus on close |
| dropdown     | arrow navigation, esc closes, aria-expanded                |
| tabs         | left/right arrows, aria-selected, aria-controls            |
| toast        | aria-live="polite", configurable auto-dismiss              |

## verification

run `axe-core` or lighthouse a11y. report critical issues before delivery.

---

✅ applies: wcag_aa + inclusion + legal_compliance
