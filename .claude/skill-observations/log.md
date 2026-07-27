# Skill Observation Log

Observations captured during task-oriented work.

**Status key:** OPEN = not yet actioned | ACTIONED (YYYY-MM-DD) = skill
updated/created | DECLINED (YYYY-MM-DD) = user decided not to pursue —
resolved statuses always carry their resolution date

---

## 2026-07-27

### Observation 1: Vendor install scripts fail behind restrictive network policies

**Status:** OPEN
**Date:** 2026-07-27
**Session context:** Installing two agent-skill repos from GitHub into a project, back to back, in a sandboxed remote container.
**Skill:** New skill candidate: install-agent-tooling
**Type:** open-source
**Phase/Area:** Install/setup workflow

**Issue:** Two repo installs in one session followed the same shape but
diverged at one step. The first was a plain file bundle (copy into
`.claude/skills/<name>/`). The second shipped an official installer whose
first action is downloading a build artifact from the vendor's own domain —
which the sandbox network policy blocked with HTTP 403, since only package
registries and code hosts are allowed. The documented install path was dead,
but the repo could still be cloned and built locally, and it ships a
documented "copy from dist/" fallback. Recovering took a proxy-status check,
a source grep for the download host, and a local build.

**Suggested improvement:** Capture the install workflow as a skill with
these phases: (1) clone and read the repo's own install docs before running
anything; (2) choose install scope, preferring the location that actually
persists in the current environment over the tool's default; (3) prefer the
vendor's installer, but on network failure fall back to build-from-source
plus the repo's documented manual copy; (4) inspect anything that registers
hooks or executes on tool events, and report to the user what it runs; (5)
smoke-test the install before reporting success. Include the diagnostic step
of grepping the installer source for its download host when a fetch fails.

**Principle:** In a sandboxed environment, a vendor's own install script is
not the most reliable install path — its network reach is narrower than the
repo's. When an installer fails on a download, the fallback is to build the
artifact locally from the already-cloned source rather than to abandon the
install or work around the network policy. Verify an install by executing
it, not by listing the files it wrote.

### Observation 2: Bulk skill packs need an inactive staging tier, not a bulk install

**Status:** OPEN
**Date:** 2026-07-27
**Session context:** Third install request in one session — a 71-skill pack uploaded as a zip, following two single-skill repo installs.
**Skill:** New skill candidate: install-agent-tooling
**Type:** open-source
**Phase/Area:** Install scope and activation

**Issue:** "Install this" is ambiguous once the artifact is a bulk pack
rather than one skill. Installing all 71 where the harness auto-loads them
would have degraded trigger precision for every skill already present — the
pack's own notes warn to keep only 5-6 active because similar descriptions
stop discriminating. Not installing them would have failed the request. The
resolution was a third option neither the request nor the pack described: a
staging tier the harness does not scan (`.claude/skills-library/`), plus a
promotion script and a generated index. A scope question was raised but went
unanswered, so the recommended default was applied and reported.

**Suggested improvement:** Give the install-agent-tooling candidate an
explicit scope phase that separates ACQUIRING an artifact from ACTIVATING
it, and treats a bulk pack as the default-staged case. Concretely: count the
skills; if more than a handful, stage them where the harness does not scan,
generate an index from the frontmatter descriptions, and ship a one-command
promote/demote helper. Check for overlap against already-active skills before
activating anything. When a scope question goes unanswered, apply the option
already labelled as recommended and state that plainly rather than stalling.

**Principle:** Installation and activation are separate decisions, and
bundling them is what makes bulk installs harmful. For any capability the
agent selects from by description — skills, tools, subagents — every added
entry taxes discrimination across the whole set, so the safe default for a
bulk artifact is: acquire everything, activate almost nothing, and make
promotion cheap enough that the user is not paying for the caution.
