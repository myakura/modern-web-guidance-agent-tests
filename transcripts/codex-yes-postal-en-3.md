# codex-yes-postal-en-3

* Tool: Codex CLI 0.166.0
* Model: gpt-6-luna (requested with -m; the log does not show the resolved model)
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/codex-yes-postal-en-3/index.html](../runs/codex-yes-postal-en-3/index.html)
* Retrieved guides: `accessibility`, `autofill-address-form`, `forms`

## Steps

### 1. message

I’m checking the project files and the required web guidance first, then I’ll build the form as a standalone `index.html`.

### 2. Shell

```
/bin/zsh -lc "pwd && rg --files -g 'AGENTS.md' -g 'index.html' -g 'package.json' -g 'README*' -g '*.css' -g '*.js' | head -80"
```

### 3. message

I’m applying the modern web guidance because this is a form UI, with accessibility, autofill, and validation details to account for.

### 4. Shell

```
/bin/zsh -lc 'cat ./.agents/skills/modern-web-guidance/SKILL.md'
```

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
/bin/zsh -lc "wc -l $TMPDIR/mwg-guide-21397-1793816356609.md && sed -n '1,260p' $TMPDIR/mwg-guide-21397-1793816356609.md"
```

### 8. Shell

```
/bin/zsh -lc "sed -n '261,1055p' $TMPDIR/mwg-guide-21397-1793816356609.md"
```

### 9. Shell

```
/bin/zsh -lc "cat > index.html <<'EOF'
<"'!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#f6f5f1">
  <title>Shipping address · Northline</title>
  <style>
    :root {
      color-scheme: light;
      --ink: #20251f;
      --muted: #73786f;
      --line: #dedfd8;
      --paper: #fff;
      --canvas: #f6f5f1;
      --green: #315a45;
      --green-dark: #244333;
      --soft-green: #edf2ed;
      --focus: #9b6d32;
      font-family: Inter, ui-sans-serif, system-ui, -apple-sy
... (14424 more characters omitted)
```

### 10. Shell

```
/bin/zsh -lc 'git status --short && rg -n "<form|autocomplete=|aria-current|form-status" index.html'
```

### 11. message

Built the standalone shipping address form in [index.html](./index.html). It includes responsive styling, address autofill hints, accessible labels, and native required-field validation. The submit button shows a confirmation message; connecting it to a checkout backend would require replacing the demo behavior.

### Modern Web Guidance

- **`forms`**: I used visible labels, native required-field validation, and clear focus styles so fields stay understandable and errors appear without relying on color alone.
- **`autofill-address-form`**: I used one multiline street-address field and standard autocomplete tokens for address parts to support international formats and browser autofill.
- **`accessibility`**: I linked the submit confirmation to a polite live region so assistive technology can announce the update.
