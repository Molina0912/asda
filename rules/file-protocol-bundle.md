# RULE: Bundled JS for file:// Protocol

// 📦 depends on: [[zero-errors]], [[nomenclatura-minusculas]]

## philosophy

**ES Modules with `import/export` require an HTTP server due to CORS. For full compatibility with `file://`, all JavaScript must be in a single bundled file without module syntax.**

## the problem

```
file:///path/to/project/index.html
└── <script type="module" src="js/main.js">
    └── import { x } from "./engine/physics.js"
           ↑ BLOCKED BY CORS: file:// has no concept of CORS
```

Browsers block ES Modules with `file://` due to CORS:

```
Access to script at 'file:///...' has been blocked by CORS policy:
Cross origin requests are only supported for protocol schemes:
chrome, chrome-extension, chrome-untrusted, data, http, https
```

## the solution: Bundling

### for small projects (< 2000 lines):

```html
<!-- ❌ PROHIBITED - ES Modules with file:// -->
<script type="module" src="js/main.js"></script>

<!-- ✅ REQUIRED - Inline or Bundle without Modules -->
<script src="js/bundle.js"></script>
```

### bundle.js structure

```javascript
(function() {
    'use strict';

    // All classes and functions in a single file
    // NO import/export, NO type="module"

    class player { ... }
    class enemy { ... }
    class level { ... }

    // Initialization at the end
    window.addEventListener('DOMContentLoaded', () => {
        new game();
    });

})();
```

### for large projects (>= 2000 lines):

Requires build tool:

| Tool              | Command                                              |
| ----------------- | ---------------------------------------------------- |
| esbuild           | `esbuild js/main.js --bundle --outfile=js/bundle.js` |
| rollup            | `rollup main.js --file=bundle.js`                    |
| vite (dev server) | `vite --port 3000`                                   |

## checklist for file:// compatibility

```
□ No `type="module"` in HTML
□ No `import` in JavaScript files
□ No `export` in JavaScript files
□ All classes/functions in one file or via Build-Tool
□ `<script src="bundle.js">` instead of `<script type="module">`
```

## project structure (bundle)

```
project/
├── index.html              # <script src="js/bundle.js">
├── styles/
│   └── main.css
└── js/
    ├── bundle.js          # All combined modules
    └── README.md          # Note: No ES Modules
```

## anti-pattern (prohibited)

```javascript
// ❌ PROHIBITED - doesn't work with file://
import { physics } from './physics.js';
export class player { ... }

// ✅ CORRECT - everything in one file
class physics { ... }
class player { ... }
```

---

✅ rules applied: bundle_for_file_protocol + no_import_export
