# Emc² — Blood port

A native desktop email client ported from
[collection-of-things/emc2](https://github.com/collection-of-things/emc2) to
[Blood](https://blood-lang.org), with the user interface built in
[BloodUI](https://github.com/Mail-0/BloodUI). No Electron, Node, browser
runtime, or web UI is used.

- **Upstream source:** `collection-of-things/emc2` at commit `e2e05c1`
- **License:** MIT (upstream `LICENSE` preserved)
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
```

## Implemented

- Encrypted local vault (AES-256-GCM JSON, `0600`-style profile files, atomic
  replace, `.bak` copy) with isolated `--profile DIR` support.
- Unified inbox across accounts: Primary, Social, Promotions, Newsletters,
  Transactions and Updates tabs, account filters, unread counts, importance
  markers, pin, snooze, archive, handled, move to tab, teach rules.
- Search query language: words, quoted phrases, exclusions, `from:`, `to:`,
  `subject:`, `body:`, `account:`, `is:read|unread|pinned`, `has:attachment`,
  `filename:`, `before:`, `after:`, draft search, and typo fallback for plain
  words of 4+ characters.
- Local sorting with teachable sender rules, auto labels (preview/apply/undo),
  and an opt-in autopilot (off by default, skips first import, reversible).
- Compose new / reply / reply all / forward, templates, per-account
  signatures, recipient validation, drafts, undo send (0/5/10/30 s), send
  later, and outbox review states that never auto-retry.
- Contacts: add/delete, recent recipients, CSV and vCard import with preview
  and duplicate preservation.
- Today: commitments with Open / Waiting / Completed, track from mail,
  complete/reopen; projects and decisions in the library.
- Calendar: month grid and agenda, date-only and timed events, validation,
  local conflict detection, follow-up fields.
- Settings: appearance (System/Light/Dark), accent colors, density, opening
  view, undo delay, privacy, autopilot, sound, MCP flag, About and storage.
- Privacy mode (mask names/addresses/quoted text), unsubscribe destination
  review with blocked unsafe destinations, encrypted workspace backups
  (Argon2id + AES-256-GCM) with preview and merge.
- BloodUI desktop app with sidebar, mail list, reader, compose, settings,
  Today, Needs attention, Contacts, Calendar, Commands palette, and toasts.
- CLI (`emc2`) with JSON output, list/search/read/thread, mail actions,
  compose/outbox, contacts, today, calendar, views, settings, backup, sync.

Detailed feature-by-feature status and evidence: [`PARITY.md`](PARITY.md).

## Not implemented yet

Real IMAP/SMTP/Gmail/Microsoft OAuth sync and delivery, AI sorting/assistant
providers, the MCP HTTP server (the setting exists but no endpoint is served),
formatted HTML mail rendering and remote images, attachment upload/download,
Google Calendar sync, invitations/RSVP/offers, reply reminders, work sessions,
phone access, sender-logo BIMI lookup, custom themes, custom keyboard
bindings, native OS integrations, and the self-updater. See `PARITY.md` for the
complete list with priorities.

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

Results at hand-off: `blood check` ok, `blood test` 32 passed / 0 failed,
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
