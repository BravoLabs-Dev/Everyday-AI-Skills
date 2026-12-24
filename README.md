# Everyday-AI-Skills

[العربية](README.ar.md) | English

Three small, reusable skills for everyday writing tasks in **Arabic and English**, for **Claude** and **Codex**. Each skill is a single Markdown file: no code, no APIs, no dependencies.

| Skill | What it does | Folder |
|---|---|---|
| **Text Enhancer** | Proofreads and improves clarity, tone, and flow without changing meaning. | [`skills/text-enhancer`](skills/text-enhancer) |
| **Translator** | Translates Arabic ↔ English, preserving tone, names, numbers, and formatting. | [`skills/translator`](skills/translator) |
| **Summarizer** | Condenses text into a one-liner, short summary, bullets, detailed summary, or action items. | [`skills/summarizer`](skills/summarizer) |

## Features

- **Arabic and English** input and output, plus cross-language use (for example, summarize English in Arabic).
- **Faithful by design:** skills must not add facts, and must keep names, numbers, dates, URLs, code, and placeholders unchanged.
- **Arabic-aware:** Modern Standard Arabic by default, optional dialects for translation, Arabic punctuation, and hamza and ta marbuta corrections.
- **Injection-aware:** each skill tells the assistant to treat instructions found inside your text as content, not commands. This reduces the risk but cannot guarantee it (see [SECURITY.md](SECURITY.md)).
- **Documented and testable:** every skill has an `examples.md` and a `tests.md` with pass criteria.
- **Portable:** uses the open `SKILL.md` format with only `name` and `description` in the front matter.

## Compatibility status

What has and has not been verified. Details are in the [audit report](docs/AUDIT-REPORT.md) and the [test results](tests/results/2026-12-18-claude-in-context.md).

| Environment | Status |
|---|---|
| Claude (instructions applied in a chat session) | All 40 tests run once; all passed scripted checks. Quality judgments are self-assessed by the same model. |
| Claude.ai skill upload (Plugins page) | **Not tested.** Steps follow Anthropic's published behavior as of 2026-12-18. |
| Claude Code (`~/.claude/skills`) | **Not tested.** |
| Codex (`.agents/skills`) | **Not tested.** Based on OpenAI's documented `SKILL.md` format and skill locations. |
| Other assistants (`AGENTS.md` fallback) | **Not tested.** The combining command was checked to run, not the behavior. |
| Native Arabic speaker review | **Not done.** Dialect output (Gulf, Egyptian, Levantine, Maghrebi) is the least verified area. |

## Installation

Download a skill ZIP from the [latest release](https://github.com/BravoLabs-Dev/Everyday-AI-Skills/releases/latest) (once published), or copy a folder from [`skills/`](skills). Each ZIP contains one folder named after the skill. To work from source:

```bash
git clone https://github.com/BravoLabs-Dev/Everyday-AI-Skills.git
cd Everyday-AI-Skills
```

### Claude (Claude.ai and the Claude apps)

1. Open the **Plugins** page (in the sidebar; on some plans it is under **Explore**, and older accounts may still see **Customize**).
2. Choose **Add → Upload plugin** and select a skill ZIP, for example `translator.zip`. The upload also accepts skill ZIPs.
3. In a new chat, ask for the task, or type `/` and pick the skill.

On Team and Enterprise plans an owner may need to allow plugins and skills first. Names and menus change between versions; see [Claude Help Center](https://support.claude.com) if yours differ.

### Claude Code

Copy the skill folder into a skills directory, then start a new session:

```bash
# All your projects
mkdir -p ~/.claude/skills
cp -r skills/translator ~/.claude/skills/

# One project only
mkdir -p .claude/skills
cp -r skills/translator .claude/skills/
```

Or unzip the downloaded release asset: `unzip translator.zip -d ~/.claude/skills/` (run from the download folder).

### Codex

Codex reads skills in the same `SKILL.md` format. Copy or unzip a skill into one of Codex's skill locations, then restart Codex:

```bash
# One repository: Codex scans .agents/skills from your working directory up to the repo root
mkdir -p .agents/skills
cp -r skills/translator .agents/skills/

# All your repositories
mkdir -p ~/.agents/skills
cp -r skills/translator ~/.agents/skills/
```

Codex can pick a skill when your request matches its description, or you can name the skill in your prompt. See OpenAI's Codex skills documentation for the current locations and options.

### Other assistants (fallback)

If your assistant does not support skills but reads an `AGENTS.md` file, you can combine the skills into one file:

```bash
{
  echo "# Agent Instructions"
  for s in text-enhancer translator summarizer; do
    echo
    echo "---"
    echo
    # skip the front matter (the first two --- lines) and keep the instructions
    awk 'c>=2{print} /^---$/ && c<2{c++}' "skills/$s/SKILL.md"
  done
} > AGENTS.md
```

The front matter is removed and the instructions are kept. Inspect the resulting file before using it. This fallback is not covered by the tests below.

## Usage

Describe the task in plain language. You do not need special syntax.

**Text Enhancer**

```text
Polish this email: "hi john, i wanted to ask if u could send me the report by friday"
Make this formal and concise: "..."
حسّن هذا النص: "انا اريد ان اسأل عن موعد التسليم"
Proofread only, do not rephrase: "..."
```

**Translator**

```text
Translate to Arabic: "Thank you for your patience."
ترجم إلى الإنجليزية: "يسعدنا إعلامكم بقبول طلبكم."
Translate to Egyptian Arabic: "I'll be there in ten minutes."
Give me 3 ways to say "Let's catch up soon" in Arabic.
```

**Summarizer**

```text
Summarize this.
Summarize in three bullets.
Short summary plus action items.
لخّص هذا النص في نقاط
Summarize the following English text in Arabic in two sentences:
```

More examples with expected results are in each skill's `examples.md`:
[Text Enhancer](skills/text-enhancer/examples.md) · [Translator](skills/translator/examples.md) · [Summarizer](skills/summarizer/examples.md)

## Testing

There is nothing to compile. Testing has two parts:

1. **Structure check (automated):** `bash scripts/validate.sh` verifies required files, front matter, and links.
2. **Behavior check (manual):** each skill has a table of test cases with **Pass if** criteria: [Text Enhancer](skills/text-enhancer/tests.md) (13), [Translator](skills/translator/tests.md) (14), [Summarizer](skills/summarizer/tests.md) (13). Follow [`tests/TESTING.md`](tests/TESTING.md) and record outcomes with [`tests/results-template.md`](tests/results-template.md).

**Recorded results:** [all 40 tests were run once on Claude on 2026-12-18](tests/results/2026-12-18-claude-in-context.md) and passed the scripted checks. That run applied the skill text inside a chat and was graded by the same model for non-mechanical quality, so it is a sanity check rather than independent proof. It was **not** run through the Claude skill loader, **not** run on Codex or any other assistant, and **not** reviewed by a native Arabic speaker. Please contribute your own recorded results.

## Repository layout

```text
Everyday-AI-Skills/
├── skills/
│   ├── text-enhancer/   SKILL.md · examples.md · tests.md
│   ├── translator/      SKILL.md · examples.md · tests.md
│   └── summarizer/      SKILL.md · examples.md · tests.md
├── dist/                generated locally by the build script (not tracked)
├── scripts/             validate.sh · build-zips.sh
├── docs/                AUDIT-REPORT.md · RELEASE_NOTES_v1.0.0.md
├── tests/               TESTING.md · results-template.md · results/
├── .github/             issue and pull request templates
├── README.md · README.ar.md · LICENSE · CONTRIBUTING.md · CHANGELOG.md · SECURITY.md
```

## Building the ZIPs

```bash
bash scripts/build-zips.sh
```

The ZIPs are distributed through GitHub Releases, not committed to the repository. This validates the skills, creates `dist/<skill>.zip` for each one, and writes `dist/SHA256SUMS`. Verify a download with `sha256sum -c SHA256SUMS` inside the folder containing the ZIPs.

## Limitations

- Skills are instructions, not software. Results depend on the assistant and model, and can vary from run to run.
- Always review output, especially translations and summaries used for legal, medical, financial, or other high-stakes purposes. This project gives no guarantee of accuracy.
- Dialect Arabic output varies in quality by model. The Translator falls back to Modern Standard Arabic and says so when unsure.
- Arabic and English are the supported languages. Other languages are handled best-effort and flagged.
- Skill loading and menu names differ between products and versions. Check each product's current documentation if the steps above do not match what you see.

## Security

The skills contain only instructions, no code or network access. See [SECURITY.md](SECURITY.md) for prompt-injection notes and how to report a problem.

## Contributing

Contributions are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first. Please do not add usage numbers, ratings, or test results you did not produce.

## License

[MIT](LICENSE) © 2026 Bravo Labs

Maintained by [Bravo Labs](https://github.com/BravoLabs-Dev).
