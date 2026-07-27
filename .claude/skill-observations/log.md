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
