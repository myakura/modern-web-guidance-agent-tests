# codex-yes-postal-en-1

* Tool: Codex CLI 0.166.0
* Model: gpt-6-luna (requested with -m; the log does not show the resolved model)
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/codex-yes-postal-en-1/index.html](../runs/codex-yes-postal-en-1/index.html)
* Retrieved guides: `accessibility`, `autofill-address-form`, `forms`

## Steps

### 1. message

I’ll first check the project’s existing files and the required web guidance, then build the shipping address form as a standalone `index.html`.

### 2. Shell

```
/bin/zsh -lc "pwd && rg --files -g 'AGENTS.md' -g 'index.html' -g 'package.json' -g 'README*' -g '*.css' -g '*.js' | head -100"
```

### 3. Shell

```
/bin/zsh -lc 'cat ./.agents/skills/modern-web-guidance/SKILL.md'
```

### 4. message

I’m applying the required modern web guidance for accessible form patterns before writing the page. The workspace appears empty, so I’m treating this as a fresh, self-contained design.

### 5. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest search "build accessible form" --skill-version 2026_10_30-58d055df'
```

### 6. Shell

```
/bin/zsh -lc 'npx -y modern-web-guidance@latest retrieve "forms,autofill-address-form,accessibility" --skill-version 2026_10_30-58d055df'
```

### 7. Shell

```
/bin/zsh -lc 'cat $TMPDIR/mwg-guide-21274-1793816343332.md'
```

### 8. File change

`./index.html` (add)

### 9. message

Created the standalone shipping address form at [index.html](./index.html). It includes responsive styling, labeled fields with autofill hints, native validation, and a sample order summary.

### Modern Web Guidance

- **`forms`**: I used visible labels, required fields, and native validation so users can identify and correct missing information (“Use visible labels; do not rely on `placeholder` alone.”).
- **`autofill-address-form`**: I used one multiline street-address field to accommodate different address formats (“Use a single `<textarea>` element for the street address if possible.”).
- **`accessibility`**: I associated labels with every form control (“Provide a label for all form controls.”).
