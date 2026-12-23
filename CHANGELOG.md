# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-18

Initial release.

### Added

- **Text Enhancer** skill: proofread, polish, formal, casual, and concise modes for Arabic and English text.
- **Translator** skill: Arabic ↔ English translation with automatic direction detection, Modern Standard Arabic by default, and optional Gulf, Egyptian, Levantine, and Maghrebi dialects.
- **Summarizer** skill: one-line, short, bullet, detailed, and action-item formats for Arabic and English text, including cross-language summaries.
- Per-skill `examples.md` and `tests.md` (13 Text Enhancer, 14 Translator, and 13 Summarizer test cases).
- Shared test fixtures, manual test procedure, and results template in `tests/`.
- `scripts/validate.sh` to check skill structure and front matter.
- `scripts/build-zips.sh` to build one ZIP per skill and a `SHA256SUMS` file in `dist/`.
- Installation instructions for Claude (Claude.ai Plugins page, Claude Code) and Codex.
- Recorded results of a single in-context run of all 40 tests on Claude (2026-12-18), with limits stated; see `tests/results/`.
- `SECURITY.md` with prompt-injection notes and reporting instructions.
- Release audit report and release notes in `docs/`.
- English and Arabic README, `LICENSE` (MIT), `CONTRIBUTING.md`, and GitHub issue and pull request templates.

[Unreleased]: https://github.com/BravoLabs-Dev/Everyday-AI-Skills/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/BravoLabs-Dev/Everyday-AI-Skills/releases/tag/v1.0.0
