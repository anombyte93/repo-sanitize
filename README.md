# repo-sanitize

**Unblock AI coding agents on repositories that contain legacy offensive-security
code — by triaging and *reversibly archiving* the genuinely offensive bits, never by
deleting or hiding anything.**

## The problem

AI coding assistants run their inputs through content classifiers. When a repo
contains real offensive-security tooling — SQLi/XSS/SSRF probes, exploit/payload
generators, Shodan/CVE-harvesting lookups, fuzzers — the classifier can refuse, and it
often refuses on *unrelated, innocuous files* in the same repo. Legitimate development
work stalls because of code that isn't even being touched.

`repo-sanitize` is a skill (for Claude Code / Codex / any agent that reads `SKILL.md`)
that helps you **triage** that code and **move the genuinely offensive modules into a
dated, logged archive outside the working tree**, so the agent can help with the rest.

## What it is — and explicitly is not

- ✅ **Triage, then reversibly archive.** Every archived file is *moved* (never deleted)
  to `~/Archives/<repo>-security-tools-<date>/` with a `MANIFEST.md` + restore steps.
  The archive is the rollback.
- ✅ **Capability-based, not word-based.** A file isn't archived because it contains the
  word `payload` or `scan`. It's archived only if it has *real offensive capability*.
- ✅ **Auditable.** It *moves* code to a logged, timestamped location — it does not hide
  it. Any audit scanning for code will find the archive.
- ❌ **Not for concealing malware, hiding breaches, or evading security audits or AI
  safety.** See [SECURITY.md](SECURITY.md). Misuse to obscure malicious code is out of
  bounds.
- ❌ **Not for repos whose offensive tooling is the product** (pentest kits, CTF
  challenges) — there, the security code *is* the point; don't sanitize it.

## Triage, not a delete-hammer (real case study)

The whole value is discriminating **true offensive capability** from code that merely
*sounds* offensive. Run on **Rosetta** — a web-scraping / API-recon project — the same
repo split cleanly two ways:

| In one repo (Rosetta) | Verdict | Why |
|---|---|---|
| `security-probes.ts` (live SQLi/XSS/SSRF), `shodan-integration.ts`, `cve-lookup.ts` + their tests | **ARCHIVE** | genuinely attack or hunt third parties |
| the scraper/recon engine — `crawler.ts`, `api-recon.ts`, `api-tool-generator.ts`, … (words like *recon*, *intercept*, *scrape*) | **KEEP** | only discovers/reads public APIs; no offensive capability |

Five modules were archived (reversibly), the rest of the engine stayed put, the consumers
were cleaned up, and the build stayed green. A blind-delete tool keying off words like
*recon* or *scrape* would have gutted the project. `repo-sanitize` keeps it whole.

## Install

**One command (any agent):**
```bash
curl -fsSL https://raw.githubusercontent.com/anombyte93/repo-sanitize/main/install.sh | bash
```
Clones the repo and symlinks the skill into the neutral `~/.agents/skills` hub. Requires
`git` and (for the verification helpers) standard Unix tools.

**Claude Code (plugin marketplace):**
```
/plugin marketplace add anombyte93/repo-sanitize
/plugin install repo-sanitize
```

## How it works

1. **Enumerate** suspects with a capability-oriented grep (candidate list, not a kill list).
2. **Triage** each file: real offensive capability → ARCHIVE; trigger-words only → KEEP (logged).
3. **Archive** the ARCHIVE set with `mv` (never `rm`) to a dated dir + `MANIFEST.md`.
4. **Clean consumers** (imports, tool registrations, pipeline phases) so the build stays green.
5. **Scrub docs** that referenced the archived capabilities.
6. **Fix dangling test refs.**
7. **Verify green** (`tsc --noEmit` / `npm test`) and commit in two reviewable parts.

Full procedure and the restore/MANIFEST template are in
[`skills/repo-sanitize/`](skills/repo-sanitize/).

## Reversibility

Nothing is deleted. Restoration = copy files back from the dated archive to their origin
paths, re-add the consumer hooks recorded in `MANIFEST.md`, re-run the typecheck. See
[`skills/repo-sanitize/reference/restore-template.md`](skills/repo-sanitize/reference/restore-template.md).

## Related

Author a skill once and use it in every agent with
**[cross-agent-skill-bridge](https://github.com/anombyte93/cross-agent-skill-bridge)** —
the bi-directional, non-destructive skill-sync tool this skill was bridged with.

## License

[MIT](LICENSE). Use responsibly — see [SECURITY.md](SECURITY.md).
