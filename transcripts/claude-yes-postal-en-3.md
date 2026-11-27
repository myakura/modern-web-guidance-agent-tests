# claude-yes-postal-en-3

* Tool: Claude Code 2.1.318
* Model: claude-sonnet-5-5
* Turns: 7
* Duration: 36 s
* Prompt: [prompts/postal-en.txt](../prompts/postal-en.txt)
* Output: [runs/claude-yes-postal-en-3/index.html](../runs/claude-yes-postal-en-3/index.html)
* Retrieved guides: `autofill-address-form`, `forms`, `validate-input-after-interaction`

## Steps

### 1. Skill

`modern-web-guidance`: shipping address form: autofill autocomplete attributes, validation, accessibility

### 2. Bash

```
npx -y modern-web-guidance@latest search "address form autofill" --skill-version 2026_10_30-58d055df
```

### 3. Bash

```
npx -y modern-web-guidance@latest retrieve "autofill-address-form,forms,validate-input-after-interaction"
```

### 4. Write

`./index.html` (content omitted)

### 5. Edit

`./index.html` (content omitted)

### 6. message

I've written the shipping address form to `index.html`. I haven't opened it in a browser or tested it.

**Fields:**
- Full name (a single field), country, address line 1, address line 2 (optional), city, state/province/region (optional), ZIP/postal code (optional) and phone (optional).
- Required fields are marked with `*`, and optional ones say "(optional)".

**Autofill:**
- Every field has a `shipping …` autocomplete token, such as `shipping address-line1` and `shipping postal-code`.
- Browsers should autofill the form from a saved address.
- The phone field uses `type="tel"`.

**Validation:**
- It uses the browser's built-in rules (`required`, `pattern`, `maxlength`).
- The red border and error message appear only after the user leaves a field or tries to submit. They don't appear while the user is typing.
- Error messages include an icon and text, so they don't rely on colour alone.
- `aria-invalid` is kept in sync with the visual error state.
- On a failed submit, the browser focuses the first invalid field.

**Other behaviour:**
- Names aren't restricted to Latin characters.
- The submit button is labelled "Proceed to payment". It is disabled only after a valid submit, to prevent double posts.
- The layout is a single column on small screens. The city/region and postal/phone pairs sit side by side when there's room.
- Inputs are at least 48px tall with a 16px font. Light and dark colour schemes are supported.

The submit handler only logs the data to the console and waits half a second. To send it somewhere, replace that with the `fetch` call that's commented out in the script. You'd also need to validate the data again on the server.

### Modern Web Guidance
- **`autofill-address-form`**: I gave each field its own `address-line1`, `address-line2` and similar autocomplete token, and used `type="tel"` for the phone field. That way autofill works even though I split the street address into separate inputs. ("If your data model needs separate address lines, use one `<input>` per line with the `address-line1`, `address-line2` … `autocomplete` tokens so that autofill still works.")
- **`forms`**: I used visible labels above each field and linked hints and errors to their inputs. I didn't disable the submit button up front. ("DON'T disable submit buttons to block validation; let users submit and highlight errors.")
- **`validate-input-after-interaction`**: I used `:user-invalid` and `:user-valid` so error styling waits until the user has finished with a field. I also added the script that keeps `aria-invalid` in sync, since the browser doesn't do that itself. I left out the fallback script because these selectors are widely supported. ("Native `:user-invalid` does not automatically sync with ARIA attributes.")
