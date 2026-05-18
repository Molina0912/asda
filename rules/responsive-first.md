# responsive-first

// 📦 depends on: [[zero-errors]], [[accessibility-baseline]]
// 📤 exports to: [[rules-readme]]

## rule

**every component must validate: mobile, tablet, desktop.**

## standard breakpoints

```
mobile:  < 640px
tablet:  640px - 1024px
desktop: > 1024px
```

## mandatory checklist

```
□ does overflow not break layout at any resolution?
□ are tap targets (buttons, links) minimum 44x44px on mobile?
□ is the main breakpoint considered?
□ does the main container not exceed max readable width?
□ is text readable without forced zoom?
□ is horizontal scroll not accidentally introduced?
□ does grid/flex adapt without breaking?
□ do images have width/height or aspect-ratio to avoid CLS?
□ is there no content cut off in mobile portrait?
```

## mandatory testing

```
□ device inspector in browser
□ verify with Device Mode in DevTools
□ test portrait and landscape on mobile
□ verify tablet portrait and landscape
```

## common violations

```css
/* ❌ INCORRECT */
.container {
  width: 1400px;
}

/* ✅ CORRECT */
.container {
  max-width: 1400px;
  width: 100%;
}

/* ❌ INCORRECT */
.button {
  padding: 2px 4px;
} /* tap target too small */

/* ✅ CORRECT */
.button {
  padding: 12px 24px;
  min-height: 44px;
}
```

---

✅ applies: mobile_first + responsive_design + no CLS
