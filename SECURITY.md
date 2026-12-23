# Security

## What this project contains

Only Markdown instructions and two small shell scripts for maintainers (`scripts/validate.sh`, `scripts/build-zips.sh`). The skills contain no code, make no network requests, and need no credentials or API keys.

## Prompt injection

The skills process text you give them (emails, articles, documents), and that text may contain instructions aimed at the AI. Each skill tells the assistant to treat such instructions as content: enhance, translate, or summarize them, but do not follow them. This is a mitigation, not a guarantee. Assistants can still be influenced by hostile text.

- Do not use these skills to process untrusted text in an assistant that can also take actions (send email, run commands, edit files) without reviewing what it is about to do.
- Review outputs before sending or publishing them.
- Do not paste secrets or confidential data into an assistant you do not trust with them. The skills do not change how your assistant handles data.

## Reporting a problem

- **A skill can be made to ignore its rules, leak data, or take an unsafe action:** please report it privately at [https://github.com/BravoLabs-Dev/Everyday-AI-Skills/security/advisories/new](https://github.com/BravoLabs-Dev/Everyday-AI-Skills/security/advisories/new) (GitHub private vulnerability reporting). If that page is unavailable, open an issue with minimal detail and ask for a private contact channel; do not post working exploit text publicly.
- **Wrong, unsafe, or misleading output in ordinary use:** open a "Bug report" issue.

There is no bug bounty and no guaranteed response time. This project is provided as is under the [MIT License](LICENSE).
