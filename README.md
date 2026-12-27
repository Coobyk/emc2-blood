# Emc² — Blood port

## Download

Latest builds (rolling from `main`, filenames carry the app version):

- **Windows installer:** [emc2-blood-setup-0.5.1.exe](https://github.com/Coobyk/emc2-blood/releases/download/latest/emc2-blood-setup-0.5.1.exe)
  · [portable zip](https://github.com/Coobyk/emc2-blood/releases/download/latest/emc2-blood-windows-x86_64-0.5.1.zip)
  · [SHA256SUMS-windows.txt](https://github.com/Coobyk/emc2-blood/releases/download/latest/SHA256SUMS-windows.txt)
- **Linux x86_64:** [emc2-blood-linux-x86_64-0.5.1.tar.gz](https://github.com/Coobyk/emc2-blood/releases/download/latest/emc2-blood-linux-x86_64-0.5.1.tar.gz)
  · [SHA256SUMS.txt](https://github.com/Coobyk/emc2-blood/releases/download/latest/SHA256SUMS.txt)
- [Release page](https://github.com/Coobyk/emc2-blood/releases/latest)

A native desktop email client ported from
[collection-of-things/emc2](https://github.com/collection-of-things/emc2) to
[Blood](https://blood-lang.org), with the user interface built in
[BloodUI](https://github.com/Mail-0/BloodUI). No Electron, Node, browser
runtime, or web UI is used.

- **Upstream source:** `collection-of-things/emc2` at commit `e2e05c1`
- **License:** MIT (upstream `LICENSE` preserved)
- **UI font:** [Geist](https://github.com/vercel/geist-font) (SIL OFL 1.1, `assets/fonts/OFL.txt`)
- **Specification:** [`spec/`](spec/README.md)
- **Parity report:** [`PARITY.md`](PARITY.md)

## What is in this repository

```
packages/
  emc2/       # core library: models, encrypted vault, search, sorting,
              # mail actions, compose, outbox, contacts, calendar, Today,
              # backups, privacy, unsubscribe review
  emc2-cli/   # `emc2` command-line client over the same profile vault
  emc2-app/   # native BloodUI desktop app
spec/         # detailed specification package built from upstream analysis
assets/brand/ # upstream MIT brand marks
assets/fonts/ # bundled Geist font files (SIL OFL 1.1)
vendor/bloodui/ # BloodUI at 150b63f with custom native font-face support
```

## Implemented

- Encrypted local vault (AES-256-GCM JSON, atomic replace, `.bak` copy) with
  isolated `--profile DIR` support.
- Accounts: add/rename/remove, provider presets, unified-inbox toggle, unread
  counts, per-account status/errors, numeric sidebar shortcuts.
- Provider connectivity: IMAP sync (LOGIN, SELECT, UID SEARCH/FETCH, headers,
  MIME, base64/quoted-printable bodies, flags, read state), remote IMAP search,
  IMAP move/seen/append; SMTP delivery (implicit TLS and STARTTLS, AUTH
  PLAIN/LOGIN, MIME multipart attachments); Gmail and Microsoft Graph OAuth
  sync/send with token refresh; OAuth authorization URL and code exchange.
- Unified inbox: Primary, Social, Promotions, Newsletters, Transactions and
  Updates tabs, account filters, unread counts, importance markers, pin,
  snooze (presets + custom minutes), archive, handled, move to tab, teach
  rules.
- Search: full query language (phrases, exclusions, fields, dates, states),
  typo fallback, draft search, and remote/provider search fallback.
- Sorting: local classification, teachable sender rules, auto labels
  (preview/apply/undo), opt-in autopilot, and optional Jev AI classification.
- Compose: new / reply / reply all / forward, templates, signatures, recipient
  validation, drafts, attachments (with 20-file/25 MiB limits), undo send
  (0/5/10/30 s), send later, outbox review states that never auto-retry, and
  provider delivery.
- AI assistant: OpenAI-compatible `chat/completions` calls for reply drafts;
  Jev decision endpoint for sorting; BYOK settings; safe fallback.
- HTML reader: sanitizing HTML analysis (scripts/styles/forms removed, 56-depth
  nesting cap, entities decoded, links/images collected) with remote images
  hidden until explicitly shown.
- Contacts: add/edit/delete, recent recipients, CSV and vCard import with
  preview and duplicate preservation.
- Today: commitments (Open/Waiting/Completed), track from mail, complete/reopen;
  reply reminders with due dates; projects and decisions.
- Work sessions: local focus blocks with validation and conflict rejection.
- Calendar: month grid and agenda, date-only/timed events, conflict detection,
  iCalendar (`.ics`) import and RSVP drafts, availability offers, and Google
  Calendar pull/push sync.
- Unsubscribe destination review (unsafe destinations blocked, `mailto` drafts,
  manual links, confirmed HTTPS request path).
- MCP endpoint: `POST /mcp` Streamable-HTTP-style JSON-RPC over loopback with
  bearer tokens, scoped grants, tool allow-lists, list/search/read/archive/
  mark-read, commitment tools, and review-only reply proposals (approval
  creates a draft; never sends).
- Phone access: pairing code, read-only LAN HTTP summary page and status API
  (`emc2 phone --pair` / `--serve`).
- Settings: all 14 sections in the desktop UI (Accounts, AI and agents, Phone
  access, Connections, Inbox, Sorting, Templates, Reminders, Notifications,
  Keyboard, Privacy, Appearance, Sender logos, About and storage).
- Appearance: System/Light/Dark, accent colours, density, design-system radii,
  custom JSON themes (import/export/select), and rendered sender badges.
- Encrypted workspace backups (Argon2id + AES-256-GCM) with preview and merge.
- Update checks against GitHub releases and SHA-256-verified downloads.
- BloodUI desktop app: sidebar, mail list, reader, compose, settings, Today,
  Needs attention, Contacts, Calendar, Work sessions, Projects, Commands
  palette, toasts, and keyboard shortcuts (`j/k`, `o`, `g` sequences, numeric
  account shortcuts, `/`, `c`, `r/a/f`, `e`, `b`, `s`, `u`, `h`, `t`, Ctrl/Cmd+K).
- CLI (`emc2`) covering every implemented feature, with JSON output, and
  `mcp --serve`, `phone --serve`, `sync`, `ai`, `update`, `sessions`,
  `reminders`, `themes`, `auto-labels`, `projects`, `invite`.

Detailed feature-by-feature status and evidence: [`PARITY.md`](PARITY.md).

## Not implemented / environment limits

- Live provider, OAuth and AI calls are implemented but could not be exercised
  against real servers without credentials in the sandbox.
- BIMI/remote sender-logo fetching (badges use known-brand colours and a
  deterministic domain colour).
- Tailscale HTTPS/passkey phone access; the port provides a LAN HTTP pairing
  page intended to sit behind Tailscale or another TLS proxy.
- OS-level integrations (tray icon, native menus, OS notifications, drag and
  drop, IME) are constrained by the current BloodUI host.
- Automatic update installation (download and SHA-256 verification are
  implemented; replacing a running binary is left to the operator).
- Rich-text compose (MIME is plain text plus attachments).
- Automatic browser OAuth callback (the CLI prints the auth URL and accepts
  the returned code).

## Build and run

Requires Blood 0.0.24 (`blood --version`). The workspace pins dependencies in
`package.lock`; BloodUI is fetched from Git at commit
`150b63f09a00503fe28c4d69764e4e62eab9f5c6`.

```sh
blood pkg fetch
blood check
blood test
blood lint
blood build emc2cli.main -o dist/emc2-cli
blood build emc2app.main -o dist/emc2
```

Run the CLI against a profile:

```sh
./dist/emc2-cli --profile /tmp/emc2-profile status
./dist/emc2-cli --profile /tmp/emc2-profile list --view inbox --unread
./dist/emc2-cli --profile /tmp/emc2-profile search 'from:ada is:unread'
./dist/emc2-cli --profile /tmp/emc2-profile compose \
  --to ada@example.test --subject 'Hello' --body 'Hi' --send
```

Run the desktop app (needs a working Linux/macOS/Windows UI host with
XCB/Wayland headers available when Blood was built):

```sh
./dist/emc2 --profile /tmp/emc2-profile
```

The first launch seeds a deterministic synthetic mailbox (`.test` addresses).

### Verification in Heaven

All compile, test and lint work for this port was done inside a Heaven
sandbox, never on the host:

```sh
hvn sandbox create small --name emc2-blood --idle-timeout 10m
hvn sandbox upload emc2-blood /work/emc2 /home/servitrum/Projects/emc2
hvn sandbox exec emc2-blood -- sh -c 'cd /work/emc2 && blood pkg fetch && blood check && blood test && blood lint'
hvn sandbox exec emc2-blood -- sh -c 'cd /work/emc2 && blood build emc2cli.main -o dist/emc2-cli && blood build emc2app.main -o dist/emc2'
hvn sandbox delete emc2-blood
```

Results at hand-off: `blood check` ok, `blood test` 46 passed / 0 failed,
`blood lint` 0 findings, both binaries built. The native window host in the
headless Heaven image was built without XCB/Wayland headers, so the app's
window could not be opened there; UI behavior is verified by BloodUI headless
tests (`packages/emc2-app/app_tests.blood`).

## Keyboard shortcuts (desktop app)

`j`/`k` move selection, `o`/Enter opens, `Esc` closes, `i` Inbox, `/` search,
`c` compose, `r` reply, `a` reply all, `f` forward, `e` archive, `b` snooze,
`s` pin/unpin, `u` read/unread, `h` handled, `Cmd/Ctrl+K` commands palette.

## Data and privacy

The profile directory defaults to `$XDG_DATA_HOME/emc2-blood` or
`~/.local/share/emc2-blood`. `vault.enc` is AES-256-GCM encrypted; `key.enc`
is the local key-file fallback (equivalent to upstream's Linux
weaker-protection path) and is called out in Settings → About. Backups are
separately passphrase-encrypted.

## Not yet public / release gate

This repository is not to be made public, given CI, or released before
Coobyk's review. No CI workflows or release artifacts were added.

## License

MIT. Original Emc² © its contributors (`LICENSE` preserved). BloodUI and
Blood are separate projects with their own terms.
