# i18n-a11y-by-default

// 📦 depends on: [[zero-errors]], [[accessibility-baseline]]
// 📤 exports to: [[rules-readme]]

## philosophy

**every UI must be internationalizable and accessible from the start, not added later.**

## i18n rules

### visible text

```ts
// ❌ INCORRECT - hardcoded text
return <button>Click here</button>;

// ✅ CORRECT - use translation system
return <button>{t('button.submit')}</button>;

// ✅ CORRECT - with variable replacement
return <span>{t('greeting.name', { name: user.name })}</span>;
```

### dates and numbers

```ts
// ❌ INCORRECT
return <span>{new Date(date).toLocaleDateString()}</span>;

// ✅ CORRECT
return <span>{formatDate(date, user.locale)}</span>;
```

## advanced a11y rules

### contrast

```
□ text/background contrast >= 4.5:1 (normal text)
□ text/background contrast >= 3:1 (large text, 18pt+ or 14pt+ bold)
□ use tools like axe-core or lighthouse to verify
```

### keyboard navigation

```
□ tab order follows logical order
□ focus visible on all interactives
□ escape closes modals/dropdowns
□ arrows navigate menus/dropdowns
□ enter activates buttons/links
```

### screen readers

```
□ aria-live for dynamic content
□ aria-label on icon-only buttons
□ aria-describedby for error messages
□ correct roles (button, dialog, alert, etc.)
□ alt text on images (or alt="" if decorative)
```

## checklist

```
□ does all visible text use translation system?
□ are dates formatted according to locale?
□ are numbers formatted according to locale?
□ is contrast verified >= 4.5:1?
□ is keyboard navigation complete?
□ is focus visible on all interactives?
□ are aria labels where appropriate?
□ is alt text on images?
□ are form errors announced?
```

---

✅ applies: inclusion + i18n_first + accessibility_by_default
