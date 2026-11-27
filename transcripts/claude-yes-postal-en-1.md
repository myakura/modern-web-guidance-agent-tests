# claude-yes-postal-en-1

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 8
* Duration: 45 s
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/claude-yes-postal-en-1/index.html](../runs/claude-yes-postal-en-1/index.html)
* Retrieved guides: `accessible-error-announcement`, `autofill-address-form`, `forms`, `required-field-feedback`

## Steps

### 1. Skill

`modern-web-guidance`: shipping address form: autofill autocomplete attributes, validation, accessibility

### 2. Bash

```
npx -y modern-web-guidance@latest search "address form autofill" --skill-version 2026_10_30-58d055df
```

### 3. Bash

```
npx -y modern-web-guidance@latest search "form validation errors" --skill-version 2026_10_30-58d055df
```

### 4. Bash

```
npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,accessible-error-announcement,required-field-feedback"
```

### 5. Read

`<local path>`

### 6. Write

`./index.html` (content omitted)

### 7. message

I've written the shipping address form to `index.html`. I haven't opened it in a browser, so the validation behavior is untested.

**Fields:**
- **Contact:** full name (one field, accepts non-Latin letters), email, and phone (optional).
- **Address:** country (a `<select>` with a starter list of 14 countries), address lines 1 and 2, city, state/province/region (optional), and ZIP/postal code (optional).
- **Submit:** the button reads "Continue to payment".

**Autofill:** every field has the right `autocomplete` token and input `type`, so browser autofill should fill the whole form.

**Validation:**
- Errors appear only after you leave a field or try to submit.
- A failed submit shows errors on all invalid fields, and the browser focuses the first one.
- Each error message is linked to its field, and `aria-invalid` is kept in sync so screen readers don't announce errors before interaction.
- The error state uses a thicker border, a tint, and text, not color alone.
- Browsers that don't support `:user-invalid` get a script fallback.

**Layout:** a single column with visible labels and a clear focus outline. Inputs are at least 48px tall with 16px text, so iOS won't zoom in on focus.

**Submit:** the page doesn't post anywhere yet. On a valid submit it logs the data to the console and shows a confirmation message. To connect it to a real endpoint, replace the `console.log` in the submit handler with a `fetch()` call. Server-side validation is still needed.

### Modern Web Guidance
- **`autofill-address-form`**: I gave each field its own `autocomplete` token and used a single full-name input. The street address uses separate `address-line1` and `address-line2` inputs, because the form also has separate city and region fields. I made the postal code optional so international addresses aren't blocked ("Do not make assumptions about 'normal' addresses").
- **`forms`**: I put the contact and address fields in a `<fieldset>` with a `<legend>` each, and set `inputmode`/`autocorrect` hints. The name pattern uses `\p{L}` so non-Latin names pass. The submit button is disabled only after a valid submit, not before ("DON'T disable submit buttons to block validation").
- **`accessible-error-announcement`** and **`required-field-feedback`**: I styled errors with `:user-invalid` and added JS that sets `aria-invalid` at the same moment. I also added a `CSS.supports` fallback ("Native `:user-invalid` does not automatically sync with ARIA attributes").
