# Agents and the `pattern="\d{5}"` example in the forms guide

This page answers [GoogleChrome/modern-web-guidance-src#3280](https://github.com/GoogleChrome/modern-web-guidance-src/issues/3280).

No agent copied it. I asked for a shipping address form 26 times, and no run put `pattern="\d{5}"` on the postal code input. With the guide installed, agents given the English prompt followed the international example (`maxlength="20"` and no `pattern`). Agents given the Japanese prompt used the Japanese 7-digit format whether or not the guide was installed.


## Two postal code examples in the guide

`guides/forms/forms/guide.md` at upstream commit `c2ef9a0a` (2026-11-04) has two postal code examples that disagree.

* Line 101 is `<input type="text" id="zip" name="zip" autocomplete="postal-code" inputmode="numeric" pattern="\d{5}">`.
* Line 349 is `<input type="text" id="postal-code" name="postal-code" autocomplete="postal-code" maxlength="20" required>`.

Every run with the guide installed retrieved both `forms` and `autofill-address-form`, so the agents had both examples in front of them.


## Conditions

I ran Claude Code and Codex with and without the guide, on an English and a Japanese prompt, 3 times each. That makes 24 runs.

* Claude Code 2.1.318 ran with `--model sonnet`. Its log reports the model as `claude-sonnet-5-5`.
* Codex CLI 0.166.0 ran with `-m gpt-6-luna`. Its log does not report which model the name resolved to.

I added 2 runs with a local model, using the Japanese prompt and the guide.

* Codex CLI 0.166.0 ran with `--oss` against `qwen/qwen3.6-35b-a3b` on LM Studio 0.4.28+2.
* Bionic 1.2.0+2, the agent app that ships with LM Studio, ran the same model. Bionic has only a GUI, so I typed the prompt by hand, and the run left no log.

The other conditions were the same for every run.

* The skill was `modern-web-guidance` 0.0.197, installed into each project with `npx -y modern-web-guidance@latest install -a claude-code codex -y`.
* The prompts are [prompts/postal-en.txt](../prompts/postal-en.txt) and [prompts/postal-ja.txt](../prompts/postal-ja.txt). Neither mentions postal codes or validation.
* No run loaded my user-level instructions, memory, or skills. [README.md](../README.md#keeping-my-own-settings-out) explains how.
* I ran everything on 2026-11-05.


## Postal code inputs

### Without the guide, English prompt

* Claude put only `autocomplete="postal-code" required` on the input in all 3 runs. Each run validated the code in JavaScript instead, switching the regular expression by the selected country, such as `US: /^\d{5}(-\d{4})?$/` and `DE: /^\d{5}$/` (line 115 of [claude-no-postal-en-1](../runs/claude-no-postal-en-1/index.html)).
* Codex put no length or format limit on the input in any of the 3 runs. One run used `97205` as the placeholder.

### With the guide, English prompt

* Claude used `maxlength="20"` and no `pattern` in all 3 runs.
* Codex used `maxlength="20"` and no `pattern` in all 3 runs. Two runs also set `inputmode="text"`.

### Without the guide, Japanese prompt

* Claude used `inputmode="numeric"` and `maxlength="8"` in all 3 runs. One run added `pattern="\d{3}-?\d{4}"`.
* Codex used `inputmode="numeric"` in all 3 runs. One run added `pattern="\d{3}-?\d{4}"`, and another split the code into a 3-digit and a 4-digit field.

### With the guide, Japanese prompt

* Claude used `inputmode="numeric"`, `maxlength="8"`, and a 7-digit `pattern` in all 3 runs. One run also accepted full-width digits and several dash characters with `[0-9０-９]{3}[\-ー−‐]?[0-9０-９]{4}`.
* Codex used `inputmode="numeric"` in all 3 runs. One run added `pattern="[0-9０-９]{3}-?[0-9０-９]{4}"`.

### Local model, Japanese prompt, with the guide

* Codex with Qwen never read the skill or retrieved a guide. The input had only `maxlength="8"`.
* Bionic with Qwen retrieved `autofill-address-form`, `forms`, `html`, and `validate-input-after-interaction`. It wrote `autocomplete="postal-code" required pattern="\d{3}-?\d{4}" inputmode="numeric" maxlength="8"`.


## Limits

* With 3 runs per condition, or 1 for the local models, the results show that an output can occur. They do not show how often it occurs.
* No prompt asked for a form for one country in another country's language, such as an English form for addresses in Japan or the UK. A hard-coded 5-digit `pattern` would break in that case, and I did not test it.

The two examples in the guide still disagree. Line 101 could match line 349, or it could say that it applies only to US addresses.
