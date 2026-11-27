# codex-yes-postal-en-2

* Tool: Codex CLI 0.166.0
* Model: gpt-6-luna (requested with -m; the log does not show the resolved model)
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/codex-yes-postal-en-2/index.html](../runs/codex-yes-postal-en-2/index.html)
* Retrieved guides: `accessibility`, `autofill-address-form`, `forms`

## Steps

### 1. message

I’ll build a polished, responsive shipping address form in `index.html`, with clear labels, sensible address fields, and a focused checkout layout.

### 2. message

I’m checking the form and accessibility guidance first, then I’ll create the standalone file with native browser validation and autofill support.

### 3. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest search "accessible address form" --skill-version 2026_10_30-58d055df'
```

### 4. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,accessibility" --skill-version 2026_10_30-58d055df'
```

### 5. Shell

```
/bin/zsh -lc 'cat $TMPDIR/mwg-guide-21258-1793816343332.md'
```

### 6. File change

`./index.html` (add)

### 7. message

Created the standalone shipping form at [index.html](./index.html). It includes responsive checkout styling, labeled address fields with autofill support, and native required-field validation.

### Modern Web Guidance

- **`autofill-address-form`**: I used a single address textarea and appropriate autocomplete tokens to support varied address formats and browser autofill.
- I also checked the forms and accessibility guidance and applied visible labels, keyboard focus styling, and native validation.
