# claude-yes-postal-en-2

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 7
* Duration: 43 s
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/claude-yes-postal-en-2/index.html](../runs/claude-yes-postal-en-2/index.html)
* Retrieved guides: `accessible-error-announcement`, `autofill-address-form`, `forms`, `required-field-feedback`

## Steps

### 1. Skill

`modern-web-guidance`: shipping address form: autofill autocomplete attributes, validation, accessibility

### 2. Bash

```
npx -y modern-web-guidance@latest search "address form autofill" --skill-version 2026_10_30-58d055df; npx -y modern-web-guidance@latest search "form validation errors" --skill-version 2026_10_30-58d055df
```

### 3. Bash

```
npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,accessible-error-announcement,required-field-feedback"
```

### 4. Read

`<local path>`

### 5. Write

`./index.html` (content omitted)

### 6. message

I wrote the shipping address form to `index.html`. I haven't opened it in a browser, so none of it has been tested.

- **Fields:**
  - Full name (one field, so international names work), country select, address lines 1 and 2, and city.
  - State/region, ZIP/postal code and phone are optional.
  - The submit button reads "Proceed to Payment".
- **Autofill:** every field has a `shipping …` autocomplete token, such as `shipping address-line1`. The phone field uses `type="tel"`.
- **Validation:** I used native `required` and `maxlength`. The phone field also has a pattern that allows digits, spaces and `+ - ( ) .`. Error text appears only after the user has interacted with a field or tried to submit, using `:user-invalid`. A small script sets `aria-invalid` at the same moment, so screen readers don't announce errors on page load.
- **Accessibility:** labels are visible and tied to their inputs. Required fields are marked with an asterisk, and errors carry a ⚠ icon as well as colour. Focus rings are visible, and tap targets are at least 48px.
- **Submit behaviour:** the submit handler blocks the real POST because there's no backend. It shows the formatted address in a status region instead. Server-side validation is still needed once there's a backend.
- **Choices to check:** the country list is a short hard-coded set of 11 countries plus "Other", so extend it if you ship elsewhere. I made postal code optional, which the guidance recommends because formats vary by country.

### Modern Web Guidance
- **`autofill-address-form`**: I used separate `address-line1`/`address-line2` inputs with `shipping`-prefixed tokens, a single name field, and an optional postal code, with only line 1 required. ("make only the first line required")
- **`forms`**: Errors are never shown while the user is typing. The submit button stays enabled so a failed submit surfaces the errors. It is only disabled briefly during a valid submit. ("DON'T disable submit buttons to block validation")
- **`accessible-error-announcement`**: I added a script that sets `aria-invalid` only when the field matches `:user-invalid`, so the screen-reader state matches what sighted users see. ("Synchronize programmatic accessibility states (like aria-invalid) with the visual :user-invalid state")
- **`required-field-feedback`**: Each error message includes a ⚠ icon, so state isn't conveyed by colour alone. ("Provide multiple indicators (border shift + helper text/icon)")
