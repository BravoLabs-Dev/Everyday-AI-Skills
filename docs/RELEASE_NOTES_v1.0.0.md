# Everyday-AI-Skills v1.0.0

First public release. Three small, reusable skills for everyday writing tasks in **Arabic and English**, for **Claude** and **Codex**. Each skill is plain Markdown: no code, no APIs, no dependencies.

## Skills

| Skill | What it does |
|---|---|
| **Text Enhancer** | Proofreads and improves clarity, tone, and flow (modes: proofread, polish, formal, casual, concise) without changing meaning. |
| **Translator** | Translates Arabic ↔ English with automatic direction detection. Modern Standard Arabic by default; Gulf, Egyptian, Levantine, and Maghrebi dialects on request. Preserves names, numbers, URLs, and placeholders. |
| **Summarizer** | One-line, short, bullet, detailed, and action-item summaries. Same-language or cross-language (for example, English text summarized in Arabic). |

## Downloads

Attach these files to the release: `text-enhancer.zip`, `translator.zip`, `summarizer.zip`, `SHA256SUMS`. Each ZIP contains one folder named after the skill with `SKILL.md`, `examples.md`, and `tests.md`.

Verify a download (with the ZIPs and `SHA256SUMS` in the same folder):

```bash
sha256sum -c SHA256SUMS
```

On macOS: `shasum -a 256 -c SHA256SUMS`.

## Install in one minute

- **Claude.ai / Claude apps:** Plugins page → Add → Upload plugin → choose a skill ZIP.
- **Claude Code:** `unzip translator.zip -d ~/.claude/skills/`
- **Codex:** `unzip translator.zip -d ~/.agents/skills/` (or `.agents/skills/` inside a repository), then restart Codex.

Full instructions, usage examples, and an `AGENTS.md` fallback are in the [README](../README.md) ([العربية](../README.ar.md)).

## Quality and testing: what was and was not verified

**Verified**

- Front matter parses as valid YAML; each skill `name` matches its folder; descriptions are within the 1024-character limit.
- All relative documentation links resolve; the structure check (`scripts/validate.sh`) passes.
- Each ZIP contains exactly the expected files, identical to `skills/`; checksums match.
- All 40 behavior tests (13 Text Enhancer, 14 Translator, 13 Summarizer) were run **once** on Claude on 2026-12-18 and passed the scripted checks. See [the recorded results](../tests/results/2026-12-18-claude-in-context.md).

**Not tested (please read)**

- **Codex:** never run. Compatibility is based on the documented shared `SKILL.md` format and Codex skill locations, plus minimal front matter (`name` and `description` only).
- **Claude skill loader:** the skills were not installed through the Plugins page or Claude Code, so automatic triggering from each skill's description is untested.
- **Test method limits:** the 40 tests applied the skill text inside a chat. They were single runs; non-mechanical quality (naturalness, tone, dialect authenticity) was judged by the same model that wrote the responses, so it is not independent evidence.
- **Arabic quality:** no native-speaker review has been done, especially for dialect output.
- **Other assistants and models, repeated runs, and run-to-run variance:** not tested.
- **The `AGENTS.md` fallback:** the combining command was checked to run, but the result was not tested in any assistant.
- **GitHub rendering** of the Arabic README and the issue and pull request templates was not checked before release.

## Known limitations

- Skills are instructions, not software. Results depend on the assistant and model and can vary between runs.
- Review output before using it for legal, medical, financial, or other high-stakes purposes. No accuracy guarantee is given.
- Prompt-injection resistance is a mitigation only. See [SECURITY.md](../SECURITY.md).
- Arabic and English are the supported languages. Other languages are handled best-effort and flagged.

## Documentation

[README](../README.md) · [README (العربية)](../README.ar.md) · [CONTRIBUTING](../CONTRIBUTING.md) · [SECURITY](../SECURITY.md) · [CHANGELOG](../CHANGELOG.md) · [Audit report](AUDIT-REPORT.md) · [Testing guide](../tests/TESTING.md)

## License

[MIT](../LICENSE), © 2026 Bravo Labs.
