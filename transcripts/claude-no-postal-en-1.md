# claude-no-postal-en-1

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 2
* Duration: 24 s
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/claude-no-postal-en-1/index.html](../runs/claude-no-postal-en-1/index.html)
* Retrieved guides: none

## Steps

### 1. Write

`./index.html` (content omitted)

### 2. message

I created `index.html` in the working directory. I haven't opened it in a browser or tested it.

- **Fields:** full name, country, address lines 1 and 2, city, state/region, postal code, optional phone, and a "billing same as shipping" checkbox.
- **Country-aware:** changing the country updates the state and postal code labels. It also switches the postal code format check, and whether the state field is required. Eight options are included: US, CA, GB, AU, DE, FR, JP and Other.
- **Validation:** errors show inline when you leave a field and clear as you fix them. On submit, focus jumps to the first invalid field.
- **Submit:** a valid form shows a summary of the address on the page. It doesn't send anything anywhere.
- **Look:** responsive layout, light and dark themes following the system setting, and browser autofill hints (`autocomplete`) on the fields.
