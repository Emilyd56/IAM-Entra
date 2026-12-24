# Learning and publishing workflow

This repository is an ongoing guided Zero Trust IAM engineering and assessment learning portfolio. [SYLLABUS.md](SYLLABUS.md) is the active curriculum from Week 3 onward; retain prior work and its recorded completion status.

Teach each lesson in connected explanations before the lab, including the mechanism, a worked example and links to prior work. Introduce relevant files with a short purpose guide. Deliver purposeful labs as coherent walkthroughs; concept-only lessons need no artificial configuration task. Reserve a small optional multiple-choice review for after instruction. During hands-on setup, ask only for observations needed to proceed. Keep references available; assess understanding rather than filename memorization. Record guided completion honestly and reserve independent proficiency claims for independent demonstrations.

From Week 3, integrate the assigned short NIST reading and use the [assessment template](curriculum/assessment-template.md) to connect business risk, control design, evidence, findings, remediation and retest. Distinguish live, simulated, tabletop and untested outcomes. Do not turn a configuration score into a claim of complete Zero Trust implementation. Recovery and licensing prerequisites remain in force.

- Keep the README as a condensed syllabus with daily checkboxes. Check a day only after its learning activity is completed; record pending work and live/simulated distinctions.
- Add new commands and explanations to `notes/powershell-reference.md` and learning evidence to the relevant journal.
- After each completed lesson or related new file/folder update, review the changes, run the relevant existing scripts, commit, and push to this repository. This is the repository owner's requested workflow; no background automatic publishing service is configured.
- Preserve remote history. Never force-push to resolve a divergence; inspect and integrate concurrent changes first.
- Publish only synthetic data and reviewed, sanitized artifacts. Do not stage credentials, raw tenant exports, private keys, or local account paths.
- Keep deliberate troubleshooting errors confined to clearly labeled practice fixtures.

The current development branch may have a `codex/` prefix; completed, reviewed updates are published to `main` as authorized by the owner. If branch protection requires a pull request, use a draft unless instructed otherwise.
