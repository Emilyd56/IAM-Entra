# Learning and publishing workflow

This repository is an ongoing guided IAM learning portfolio.

For early-week teaching, explain lessons in connected sections and introduce relevant files with a short purpose guide. Reserve a small number of multiple-choice questions for the end of a lesson, one at a time. During hands-on setup, ask only for observations needed to guide the next step. Keep references available; assess understanding rather than filename memorization. Record guided completion honestly and reserve independent proficiency claims for independent demonstrations.

- Keep the README as a condensed syllabus with daily checkboxes. Check a day only after its learning activity is completed; record pending work and live/simulated distinctions.
- Add new commands and explanations to `notes/powershell-reference.md` and learning evidence to the relevant journal.
- After each completed lesson or related new file/folder update, review the changes, run the relevant existing scripts, commit, and push to this repository. This is the repository owner's requested workflow; no background automatic publishing service is configured.
- Preserve remote history. Never force-push to resolve a divergence; inspect and integrate concurrent changes first.
- Publish only synthetic data and reviewed, sanitized artifacts. Do not stage credentials, raw tenant exports, private keys, or local account paths.
- Keep deliberate troubleshooting errors confined to clearly labeled practice fixtures.

The current development branch may have a `codex/` prefix; completed, reviewed updates are published to `main` as authorized by the owner. If branch protection requires a pull request, use a draft unless instructed otherwise.
