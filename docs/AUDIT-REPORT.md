# Everyday-AI-Skills v1.0.0: Release Audit Report (2026-12-18)

## Status
Audit completed on 2026-12-18. All issues listed below were fixed before release. Items that could not be tested are listed under "Could not be tested" and repeated in the [release notes](RELEASE_NOTES_v1.0.0.md). The repository links, copyright holder (Bravo Labs), ZIP packages, and checksums were finalized after this audit; the skill instructions were not changed afterwards.

## Issues found and fixed
| # | Finding | Fix |
|---|---|---|
| 1 | README Claude.ai install steps (Settings → Capabilities) were outdated; the current flow is the Plugins page → Add → Upload plugin | Rewrote in both READMEs, with a note that menus change |
| 2 | README claimed skills were "safe with untrusted text" (overclaim) | Reworded to "injection-aware", added `SECURITY.md` |
| 3 | Text Enhancer examples added shadda diacritics, contradicting its own "no diacritics" rule | Rule made precise (tanween like ـاً allowed), examples corrected, Translator rule aligned |
| 4 | Text Enhancer rule said "keep dialect" but Example 3 converted dialect to standard Arabic | Rule and example made consistent |
| 5 | Notes output was inconsistent (rule said always, examples mostly omitted) | Notes now only when asked or when something could not be safely fixed; added test TE-13 |
| 6 | TR-11 asked to translate an English sentence into English | Test now uses an Arabic source |
| 7 | SU-07 said "an English paragraph" without specifying which | Test now names the metro article |
| 8 | Summarizer "detailed" length rule could mislead on short texts | Now "never longer than about a quarter of the source" |
| 9 | Translator example 3 gave an awkward primary translation | Simplified |
| 10 | Test counts changed (13/14/13 = 40) | Updated everywhere |

## Behavior tests (40)
- **Run:** all 40, once, on Claude in a chat session with the skill text in context. **40/40 passed scripted checks** (preserved URLs/emails/numbers/placeholders, output language, bullet/sentence/word counts, no stray diacritics, key facts).
- **Self-assessed:** naturalness, tone, dialect authenticity. Graded by the same model that wrote the responses; no native Arabic review.
- Full record: [`tests/results/2026-12-18-claude-in-context.md`](../tests/results/2026-12-18-claude-in-context.md).

## Could not be tested
- **Codex:** no Codex access here. Compatibility rests on the documented shared `SKILL.md` format and `.agents/skills` locations, and on the front matter being minimal (`name`, `description` only). Not run on Codex.
- **Claude skill loader:** skills were not installed through the Claude.ai Plugins page or Claude Code, so auto-triggering from the `description` was not tested.
- **Other models/assistants, repeated runs, run-to-run variance:** not tested.
- **Independent isolated runs:** no API key was available, so each test could not be run in a fresh context.
- **Native-speaker Arabic review**, especially Gulf/Egyptian dialect output: not done.
- **Agent Skills spec validator:** no official validator was available; front matter was parsed with a real YAML parser and checked against the documented rules (lowercase-hyphen name matching the folder, description ≤1024 characters).
- **Live GitHub rendering** (including Arabic README layout) and issue/PR templates: not tested.

## Verified
- Front matter parses as YAML; names match folders; descriptions 430, 446, 501 characters.
- All relative Markdown links resolve; `validate.sh` passes.
- Each ZIP has exactly `<skill>/SKILL.md`, `examples.md`, `tests.md`; extracted contents are byte-identical to `skills/`; `sha256sum -c` passes.
- No dependencies, code, network access, usage statistics, or invented contributors in the repository.

## MIT license
Standard MIT text, year 2026, copyright holder Bravo Labs.
