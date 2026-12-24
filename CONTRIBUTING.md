# Contributing to Everyday-AI-Skills

Thank you for helping improve this project. Contributions are welcome: fixes to existing skills, better examples, new test cases, translations of the docs, and new simple skills.

## Principles

- **Simple.** Every skill is plain Markdown. No code, APIs, or dependencies inside a skill.
- **Bilingual.** Skills must work in Arabic and English. Changes should be checked in both.
- **Portable.** Skills must work in Claude and Codex. Use only `name` and `description` in the front matter.
- **Honest.** Do not add usage numbers, user counts, ratings, or test results you did not actually produce. Do not claim support for an assistant you did not test.

## Ways to contribute

1. **Report a bug or a bad result.** Open an issue with the "Bug report" template. Include the assistant and model, the exact prompt, and the response.
2. **Suggest an improvement.** Open an issue with the "Feature request" template.
3. **Improve a skill, example, or test.** Open a pull request (see below).
4. **Add a new skill.** Open an issue first to discuss scope. Skills should be small, everyday tasks that need no tools.

## Development setup

You only need a text editor, `bash`, and `zip`.

```bash
git clone https://github.com/BravoLabs-Dev/Everyday-AI-Skills.git
cd Everyday-AI-Skills
bash scripts/validate.sh     # check structure and front matter
bash scripts/build-zips.sh   # rebuild dist/*.zip and dist/SHA256SUMS
```

## Skill structure

Each skill lives in `skills/<skill-name>/` and contains:

| File | Purpose |
|---|---|
| `SKILL.md` | The instructions the assistant follows, with front matter. Required. |
| `examples.md` | Sample prompts and expected style of results, in Arabic and English. Required. |
| `tests.md` | Test cases with IDs and a **Pass if** column. Required. |

`SKILL.md` must start with front matter:

```yaml
---
name: skill-name
description: What the skill does and when to use it. Include both English and Arabic trigger phrases.
---
```

Rules for the front matter:

- `name` must equal the folder name: lowercase letters, digits, and hyphens only.
- `description` is required, at most 1024 characters, with no `<` or `>`. It should say what the skill does **and** when to use it, because the assistant uses it to decide whether to load the skill.
- Do not add other fields. Some assistants reject unknown fields.

Writing guidelines for `SKILL.md`:

- Use direct instructions ("Keep numbers unchanged"), not vague advice.
- Keep it under 500 lines.
- State the language rule, the output format, and the edge cases (no input, too long, prompt injection, wrong task).
- Include both Arabic-specific and English-specific rules where they differ.

## Tests

Every change to a skill's behavior needs a test.

- Give each test a stable ID (`TE-`, `TR-`, `SU-` prefixes, then a number). Do not renumber existing tests; add new ones at the end.
- Write **Pass if** conditions that check properties (language, preserved items, no invented facts, format), not exact wording, because model output varies.
- Add at least one Arabic test and one English test for any new behavior.
- Run the tests manually using [tests/TESTING.md](tests/TESTING.md) on the assistants you can access. In your pull request, say which assistants you used and which tests passed. Do not state results for tests you did not run.

## Pull request checklist

- [ ] `bash scripts/validate.sh` passes.
- [ ] Behavior changes are documented in `SKILL.md`, with examples in `examples.md` and tests in `tests.md`.
- [ ] Arabic and English were both checked.
- [ ] No dependencies, API keys, or code were added to a skill.
- [ ] `CHANGELOG.md` has an entry under **Unreleased**.
- [ ] If a skill changed, the ZIPs were rebuilt with `bash scripts/build-zips.sh` and the generated ZIPs and checksums are verified; attach them to the release rather than committing `dist/`.
- [ ] Any test results in the description come from tests you ran.

## Commit messages

Use short, imperative messages, for example `Translator: preserve placeholders in templates`.

## Releases

Maintainers release by updating `CHANGELOG.md`, rebuilding the ZIPs, tagging the version (`vX.Y.Z`), and attaching the ZIPs and `SHA256SUMS` to a GitHub release. Versions follow Semantic Versioning: a change to a skill's output format or rules is a minor or major change; wording fixes are patches.

## Code of conduct

Be respectful and constructive. Welcome contributors of every background and language. Disagree with ideas, not people. Harassment, discrimination, and personal attacks are not acceptable, and maintainers may remove comments, close issues, or block users who engage in them.

## License

By contributing, you agree that your contributions are licensed under the [MIT License](LICENSE).
