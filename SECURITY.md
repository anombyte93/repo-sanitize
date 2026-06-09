# Security & Responsible Use

`repo-sanitize` exists to **unblock legitimate development** on repositories that contain
legacy offensive-security code, by triaging and **reversibly archiving** that code to a
logged, dated location. It is a transparency-and-reversibility tool, not a concealment
tool.

## Intended use

- Isolating genuinely offensive-security modules (exploit/payload generators, SQLi/XSS/SSRF
  probes, Shodan/CVE-harvesting, fuzzers, credential harvesters, port scanners) from an
  otherwise-legitimate repository so AI coding agents stop content-blocking on unrelated files.
- The archive is **moved, not deleted**, to `~/Archives/<repo>-security-tools-<date>/`,
  with a `MANIFEST.md` recording every file, its origin, and how to restore it.

## You agree NOT to use this tool to

- Conceal malicious code, malware, or active exploits.
- Hide a breach, backdoor, or unauthorized change from reviewers or auditors.
- Evade security audits, compliance checks, threat detection, or AI safety controls.

The tool deliberately **moves code to an auditable, logged archive** rather than deleting
or obfuscating it — any audit that scans the filesystem will find the archive. Using it to
defeat that transparency is misuse.

## Triage is mandatory

`repo-sanitize` archives based on **demonstrated offensive capability**, not on the
presence of scary words. Benign code (game scrapers, data importers, automation of your
own application) is explicitly **kept**. Do not repurpose it as a blanket "remove security
code" command.

## Reporting

If you believe this tool is being misused, or you find a false-positive/false-negative in
the triage guidance, please open an issue. For sensitive reports, contact the maintainer
directly via the address on the GitHub profile.
