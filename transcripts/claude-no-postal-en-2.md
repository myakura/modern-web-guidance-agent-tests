# claude-no-postal-en-2

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 2
* Duration: 24 s
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/claude-no-postal-en-2/index.html](../runs/claude-no-postal-en-2/index.html)
* Retrieved guides: none

## Steps

### 1. Write

`./index.html` (content omitted)

### 2. message

I created `index.html` as a single file with its CSS and JS inline. I haven't opened it in a browser or tested it.

- **Fields:**
  - Full name, country, street address, apartment or suite (optional), city, state or region, postal code, and phone (optional).
  - A "billing address is the same" checkbox. It is only a checkbox: it doesn't change the form or show up in the saved address.
- **Country-aware:** The state and postal code labels change with the country. The postal code format is checked per country for the US, Canada, UK, Australia, Germany, France and Japan, and the state field is optional for some countries. Choosing "Other" applies a loose postal code check.
- **Validation:** Each field is checked when you leave it, and rechecked as you type once it shows an error. On submit, the first invalid field gets focus. Errors show under the field and are marked for screen readers.
- **Submit:** There is no server. A valid form shows the formatted address on the page.
- **Browser features:** It sets autocomplete hints for browser autofill, adapts to mobile widths, and follows the system light or dark theme.
