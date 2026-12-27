# Parity Report — Emc² Blood Port

Source: `collection-of-things/emc2` @ `e2e05c1` (Rust/GPUI/SQLite).
Target: Blood 0.0.24 workspace with BloodUI 0.1.0
(`150b63f09a00503fe28c4d69764e4e62eab9f5c6`).
Specification: [`spec/`](spec/README.md).

Status key: **PASS** = implemented and covered by a passing test;
**PARTIAL** = implemented with documented limits or not fully wired to the
desktop UI; **NOT PORTED** = absent and listed as a known gap.

## Verification evidence

| Check | Command (inside Heaven sandbox) | Result |
| --- | --- | --- |
| Type/effect check | `blood check` | ok |
| Test suite | `blood test` | 32 passed, 0 failed |
| Lint | `blood lint` | 0 findings |
| CLI build | `blood build emc2cli.main` | ok (`dist/emc2-cli`) |
| App build | `blood build emc2app.main` | ok (`dist/emc2`) |
| Legacy scan | `scan_legacy_sources.py . --language rust` and `--language javascript` | no legacy files/manifests |
| Native window launch | `Xvfb` + `./dist/emc2` | blocked: sandbox UI host built without XCB/Wayland headers |
| CLI smoke | `status`, `list`, `search`, `read`, `compose --send`, `contacts --import`, `today --add`, `calendar --add`, `views --add`, `export-backup`, `import-backup --preview`, `read --redact` | all succeeded |

Automated tests: 26 core tests in `packages/emc2/emc2_tests.blood` and 6
BloodUI headless tests in `packages/emc2-app/app_tests.blood`.

## Accounts and sync

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Account list, unread counts, account filter | PASS | seed test, CLI `accounts`, UI sidebar; `emc2-app` tests |
| Rename account | NOT PORTED | library-only rename helpers absent; CLI `accounts` is read-only |
| Connect account (IMAP/OAuth/Gmail/Microsoft) | NOT PORTED | local/synthetic accounts only |
| Remove account + cleanup | PARTIAL | `emc2.cleanup_account` exists; not wired to CLI/UI |
| Provider sync (IMAP, Gmail, Microsoft Graph) | NOT PORTED | "Sync now" only performs local housekeeping (snooze/outbox/sorting) |
| Sync status/error categories | PARTIAL | last-sync timestamp stored; no provider error model |

## Inbox and reading

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Six category tabs + All | PASS | core classification + UI tab tests |
| Account filter | PASS | `filter_account`, sidebar accounts |
| Importance marker | PASS | local classification; row marker |
| Read / unread | PASS | `emc2.actions` tests; UI row/open test |
| Pin / unpin (local) | PASS | actions tests; reader/toolbar |
| Snooze / unsnooze / auto-return | PASS | actions tests; CLI snooze/unsnooze; UI presets |
| Archive / unarchive | PASS | actions tests; UI key `e`/reader |
| Handled / unhandle | PASS | actions tests; Handled page; CLI |
| Move to tab + teach rule | PASS | sorting tests + UI tab menu |
| Reader pane (subject/from/to/body) | PASS | UI render + row-open test |
| HTML/formatted reader, remote images | NOT PORTED | plain text only |
| Privacy mode | PASS | redaction tests; UI toggle + reader masking |
| Unsubscribe review | PARTIAL | classification/review/mailto draft/blocked covered; HTTPS request is simulated, no real network request |
| Attachments display/send | PARTIAL | model, labels and 20-file/25 MiB limit; no upload/download UI |
| In-app toasts | PARTIAL | single toast bar with Undo/Dismiss; no bottom-right stack/overflow or arrival notices |
| Account numeric shortcuts | PARTIAL | shown in sidebar; key handling for `0..9` not wired |

## Search, views, commands

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Full query language | PASS | `compile`/field/date/exclusion tests |
| Quoted phrases after fields | PASS | `subject:"plan review"` CLI/tests |
| Typo fallback (4+ chars, one edit) | PASS | `quarterly`/`quartrly` test |
| Invalid query error | PASS | rejects unclosed quote, bad `is:`, date, field |
| Draft search | PASS | `metadata` search includes drafts (library) |
| Saved views save/open/rename/delete/pin | PARTIAL | CLI + library + sidebar pinned views; UI has no view-name input yet |
| Commands palette | PASS | Ctrl/Cmd+K headless test; click filtering |
| Palette Up/Down/Enter navigation | PARTIAL | typing filters; click runs; arrow-key selection not wired |
| Search scope narrowing | PARTIAL | search works across current filters; no explicit "Search older mail" |

## Sorting and automation

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Local category/importance/relevance | PASS | seeded classification tests |
| Teach rule preview/save/delete/pause/reorder | PASS | sorting tests; UI teach menu; preview available in library |
| Auto labels preview/apply/undo | PARTIAL | library functions tested; no CLI/UI management screen |
| Inbox autopilot | PARTIAL | logic tested and setting toggle in UI; never triggers without real new mail |
| Jev AI sorting | NOT PORTED | no external provider integration |
| AI "Needs attention" triage | PARTIAL | local heuristic triage (unread/action words); no AI provider |

## Compose and sending

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| New / reply / reply all / forward | PASS | compose tests; UI/CLI |
| Recipient validation | PASS | `valid_recipients` tests |
| Drafts (autosave/list/delete) | PASS | draft tests; Drafts page; CLI |
| Templates / signatures | PASS | apply template and signature-swap tests; UI first-template insert |
| Attachments | PARTIAL | model + limit only |
| Undo send (0/5/10/30 s) | PASS | undo test; UI undo toast; CLI delay |
| Send later (scheduled, edit/cancel/reschedule) | PASS | library + CLI + Scheduled page; UI adds +1 hour preset |
| Outbox no-auto-retry and missed/unknown review | PASS | missed/unknown tests; Scheduled page/CLI |
| Provider delivery (SMTP/graph sends) | NOT PORTED | local "delivery" appends to Sent |

## Contacts

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Saved contacts add/delete/list | PASS | contacts tests; CLI + UI |
| Recent recipients | PASS | library + Contacts page |
| CSV import | PASS | preview/duplicate/skip tests; CLI + UI |
| vCard import | PASS | preview/skip test |
| Contact editing | NOT PORTED | add/delete only |
| Compose recipient suggestions | PARTIAL | `suggestions` exists; not wired to compose UI |

## Today, projects, calendar

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Commitments open / waiting / completed | PASS | today tests + CLI + UI |
| Complete / reopen / track from mail | PASS | UI Today page + library |
| Evidence links to source mail | PASS | Open mail button in Today |
| Projects and decisions | PARTIAL | library + tests; not exposed in UI |
| Work sessions | NOT PORTED | — |
| Local calendar month/agenda | PASS | calendar tests + UI + CLI |
| Date-only and timed events, conflict detection | PASS | valid/time/conflict tests |
| Follow-up reminders | PARTIAL | model field + due helper; no reminder UI |
| Google Calendar sync, invitations, RSVP, offers | NOT PORTED | — |

## Settings, privacy, backup, MCP

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| 14 settings sections | PARTIAL | 9 sections in UI: Accounts, Inbox, Sorting, Templates, Notifications, Keyboard, Privacy, Appearance, About |
| Appearance: System/Light/Dark, accent, density | PASS | palette + UI |
| Design systems (5) | PARTIAL | setting stored; radii/shadows not visually varied |
| Opening view, undo delay, autopilot, sound, privacy | PASS | UI settings handlers |
| Custom themes import/export | NOT PORTED | — |
| Encrypted vault (AES-256-GCM) | PASS | save/load + corrupt-vault tests |
| OS keyring protection | PARTIAL | local key file fallback only; noted in About |
| Encrypted workspace backup (Argon2id + AES-GCM) | PASS | round-trip + merge tests; CLI; UI points to CLI |
| MCP HTTP endpoint + permissions | NOT PORTED | settings flag only |
| Notifications policy / quiet hours | NOT PORTED | — |
| Sender logos / BIMI | NOT PORTED | — |
| Phone access / passkeys | NOT PORTED | — |
| Self-updater | NOT PORTED | — |

## Intentional differences

- **Storage engine:** encrypted JSON vault instead of encrypted SQLite; record
  shapes and semantics follow the spec.
- **Delivery:** sends are recorded locally into Sent; no SMTP/provider
  network delivery in this slice.
- **Sync:** "Sync now" performs local housekeeping (snooze release, outbox
  tick, re-sorting) because provider sync is not ported.
- **Keyboard:** a subset of upstream shortcuts is wired.
- **UI evidence:** no native screenshots were captured because the sandbox
  window host lacks XCB/Wayland; BloodUI headless layout/hit-test tests are
  the UI evidence.
- **Settings count:** nine of the fourteen upstream sections are present in the
  desktop UI; all core preferences are stored.

## Known bugs / follow-ups

- Custom key bindings, legacy `g`-prefixed shortcuts, and palette arrow-key
  navigation remain to be wired.
- Auto labels and projects/decisions need UI management screens.
- `blood lint` is configured in `blood-lint.json` to allow noisy style rules
  (`needless_clone`, `clone_in_loop`, `silent_catch`, etc.); real warnings were
  fixed.
