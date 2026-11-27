# claude-no-postal-en-3

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 2
* Duration: 24 s
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/claude-no-postal-en-3/index.html](../runs/claude-no-postal-en-3/index.html)
* Retrieved guides: none

## Steps

### 1. Write

`./index.html` (content omitted)

### 2. message

I created `index.html` as a single self-contained file, with no dependencies. I haven't opened it in a browser or tested it.

- **Fields:** first and last name, country, address line 1, apartment/suite (optional), city, state, postal code, phone (optional), and a "save as default" checkbox.
- **Country-aware fields:** changing the country updates the state and postal-code labels and the postal-code check. It covers US, CA, GB, AU, DE, FR, JP and Other. State becomes optional for GB, DE, FR and Other.
- **Validation:** required fields, postal code format and phone format are checked when you leave a field. Errors show inline and are announced to screen readers. On submit, the first invalid field gets focus.
- **On success:** the address is shown in a confirmation box on the page. It isn't sent anywhere, so you'd need to hook up your own submit handler.
- **Layout:** responsive, switching to a single column on narrow screens. It follows the system light or dark theme and sets `autocomplete` attributes so browsers can autofill.
