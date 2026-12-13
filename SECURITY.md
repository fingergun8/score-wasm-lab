# Security review notes

**Experimental offline code. Independent security review is outstanding. Do not expose it as a public service.** Only reviewed fixtures were used. No vulnerability testing, live service probes or access to private tickets.

## Boundaries

Treat score authors, templates, ABC data, uploads, generated files, compiler logs and client claims as untrusted. Protect the host, credentials, other jobs, private drafts, publication integrity, reader devices and service capacity. The local trusted base includes Python, Win32, Deno/V8, loader glue, the pinned assets, the validator and the operator-controlled destination. Guile runs inside the WebAssembly build. No host mount, user-supplied module, network API or arbitrary path is provided to the score.

| Threat | Lab behavior | Required before deployment |
|---|---|---|
|Guest reaches host resources|Fixed static module graph and virtual filesystem. Binary assets and source via stdin. Minimal environment, no prompt. Worker verifies denial of read, write, net, env, run, sys, FFI and import permissions|Separate OS identity and isolated single-use VM or reviewed sandbox, no sockets or egress, no service account or credentials, read-only root, bounded scratch, drop capabilities, no privilege escalation and reviewed syscall policy. Audit imports and build provenance|
|CPU, memory and queue exhaustion|One process per [Job Object](https://learn.microsoft.com/en-us/windows/win32/procthread/job-objects), assigned before input. 1 GiB commit, 110 user CPU seconds, 135 s wait, kill on close, V8 old space 256 MiB. 64 KiB UTF-8 input. No retry|Apply cgroup limits to the complete pipeline including supervisor, validation and rasterizer. Add queue quotas, cancellation, rate limits and global admission. Deadlines must cover allocation and all I/O|
|Unexpected output or active content|8 MiB combined, stdout 12 MiB, stderr 64 KiB, log callback 65,536 characters. One optional MIDI and 1–8 consecutive SVG pages. Rebuild from parsed elements and typed attributes. No user paths, links, external resources or general CSS|Independent parser review and isolated rasterization. Serve approved assets on a cookieless domain with fixed MIME, nosniff, restrictive CSP and image-only embedding. Never inline compiler markup|
|MIDI or audio overload|SMF 0/1 only, 512 KiB, 32 tracks, 50,000 events, bounded ticks, tempo and length fields. Only a subset of notes, programs and meta events. No SysEx|Separate decoder and synth sandbox, cap decoded duration, voices, samples and WAV bytes. Escape metadata. Apply equivalent checks to overrides|
|Cache poisoning, disclosure or partial writes|New trusted local destination only. Validate all files, hash them, rename staged directory. No web publication|Private staging, independent binding of source to worker output, scoped immutable keys, authenticated manifest, atomic promotion, retention and revocation. Redact diagnostics and forbid shared preview caches|

[Deno's permission model](https://docs.deno.com/runtime/fundamentals/security/) trusts initial modules. The runtime itself can read its bootstrap files and use its cache. Job Objects constrain resources and do not enforce filesystem or network isolation. No OS-level egress audit or containment certification was performed. A runtime compromise remains in scope for independent review. The controller starts the worker before assignment and only sends input after successful assignment.

## Linux supervisor

The Linux path uses the same fixed Deno flags and guest format. It uses a single-threaded Python launcher, a fresh process group, hard CPU limit of 111 seconds with soft limit 110, no core files, bounded descriptors and pipes, and a 135 s wall deadline. A sampled /proc high-water RSS above 1 GiB causes rejection. Sampling can miss spikes. This path relies on a separate memory-limited VM for hard containment. It lacks a cgroup process-count constraint. Use an independent per-job cgroup, egress controls and a dedicated unprivileged identity before considering any service deployment. The VM smoke test had no network adapter or host filesystem shares.

## Output profile and gaps

`validate.py` rejects DTDs, limits SVG to 2,500,000 bytes per page, checks namespace, dimensions, nesting and node counts and reconstructs approved shapes and text. It drops the known constant whitespace rule and sets xml:space on tspans. XML tree construction precedes node limits. Path data has lexical checks only. Geometry, rendering complexity, visual deception, font selection and full MIDI semantics remain unverified. Resource limits apply at different stages. Large guest buffers can exist before output checks. Rejecting unsupported output is intentional.

`render.py` accepts a destination chosen by a trusted operator. Logs may contain user text. Never send raw logs to a page. Hashes detect changes but provide no authentication. `native.py`, `tempo.py`, `browser.py`, `declarative.py`, `visual.py` and the wiki seeder are offline comparison tools for fixed files only. Native LilyPond executes Scheme with the caller's privileges. Keep it offline in a disposable environment. Never add automatic native fallback. The PHP changes neither enable execution nor establish a trust boundary.
