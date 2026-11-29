# cococolacake.party

Coco's website: one `index.html` and an `assets/` folder, served by GitHub Pages from `main` at cococolacake.party. Cloudflare is the domain registrar and DNS only. No build step, tests or releases. This file is how each change gets made.

## Workflow

Coco is new to git: explain git and terminal steps simply, one at a time. The goal is speed: size the process to the change, and never leave Coco waiting.

### Sizes

- **Tiny** (a typo, a colour, a spacing or wording fix): no issue, no plan, no review agent. The PR is the record.
- **Normal** (a bug fix, small polish): a short issue, then start right away. The plan goes in the PR description.
- **Big** (a new feature): use the `grilling` skill to interview Coco as much as it takes, write the plan into the issue, and wait for Coco to approve it (label `ready`). Before posting a plan, check each worked example in it against the rule it illustrates.

Changes already agreed in chat can be built together without waiting for approval. Issues opened by other people: label and summarize them, and build nothing until Coco picks one.

### Steps

1. **Build** on a branch named after the issue or change, e.g. `42-new-project-card`, starting from the latest `main` on GitHub rather than Coco's local folder. Bundle related tiny and normal fixes into one PR so Coco tests them together.
2. **Review** (normal and big only). A subagent that didn't write the code runs `code-review` on the branch, against the issue and "Keep it lean" below. It can run while Coco tests. Fix what it finds, or say why not.
3. **PR.** Open a normal PR (not a draft). Put `Fixes #<issue>` in the description when there is one. Merging to `main` publishes the site.
   - Commit as `Coco <183875663+cococolacake@users.noreply.github.com>`.
   - Commits and PRs carry no AI attribution lines and no session links.
4. **Coco tests it** with `.\test-pr.bat <PR number>` from the repo folder, which switches to the PR's branch and opens the site.
5. **Merge.** Coco merges, or says "merge 42" and Claude merges it with `gh api -X PUT repos/cococolacake/cococolacake.github.io/pulls/42/merge` (the GraphQL `gh pr` commands are blocked in Claude sessions).
6. **Keep going.** While Coco tests one PR, start the next one on its own branch.
7. **Wrap-up.** Comment on the issue with what's done and what's left. A retro is optional: do one only when something went wrong or felt slow, and suggest a change to this file when the same thing went wrong twice.

## Keep it lean

- Build exactly what the issue asks for. Put other ideas in the PR description as suggestions.
- Comments explain why, never what.
- Add a helper, option or flag only when something uses it now.
- Handle the errors that can really happen and let the rest surface.
- Remove unused CSS, debug logging and commented-out code before review.
- Reuse an existing helper before writing a new one.
- Fluff you spot outside the issue goes in the PR description, for its own `cleanup` issue.

## Rules for this repo

- Labels and buttons explain themselves. Skip hint text that repeats a label.
- Write without em dashes.

## Agent skills

### Issue tracker

Issues live in this repo's GitHub Issues, used through the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

needs-plan, needs-info, ready, ready-for-human, wontfix, with bug, feature, polish and cleanup for the type. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `CONTEXT.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.
