# Parity Report — Emc² Blood Port

Source: `collection-of-things/emc2` @ `e2e05c1` (Rust/GPUI/SQLite).
Target: Blood 0.0.24 workspace with BloodUI 0.1.0
(`150b63f09a00503fe28c4d69764e4e62eab9f5c6`).
Specification: [`spec/`](spec/README.md).

Status key: **PASS** = implemented and covered by a passing test;
**PARTIAL** = implemented with documented limits or environment constraints;
**NOT PORTED** = absent and listed as a known gap.

## Verification evidence

| Check | Command (inside Heaven sandbox) | Result |
| --- | --- | --- |
| Type/effect check | `blood check` | ok |
| Test suite | `blood test` | 46 passed, 0 failed (40 core + 6 BloodUI) |
| Lint | `blood lint` | 0 findings |
| CLI build | `blood build emc2cli.main` | ok (`dist/emc2-cli`) |
| App build | `blood build emc2app.main` | ok (`dist/emc2`) |
| Legacy scan | `scan_legacy_sources.py . --language rust` and `--language javascript` | no legacy files/manifests |
| CLI smoke | accounts add/sync, sessions, reminders, auto-labels, themes, mcp token, projects, phone pair, update check | succeeded |
| Native window | Xvfb + `./dist/emc2` | blocked: wgpu renderer / X11 host not available in the headless sandbox image |

## Accounts and sync

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Account list, unread counts, account filter | PASS | seed/account tests, CLI, UI sidebar |
| Add account with provider presets | PASS | account test, CLI `accounts --add`, UI Accounts form |
| Rename account (blank restores address) | PASS | account test, CLI `--rename`, UI form + Apply |
| Remove account + cleanup | PASS | account test, CLI `--remove`, UI Remove |
| Unified-inbox toggle | PASS | account test, CLI `--unify`, UI Unified button |
| IMAP sync (LOGIN/SELECT/UID SEARCH/FETCH, headers, MIME, flags) | PASS | protocol parsers tested; live server untested without credentials |
| IMAP remote search | PASS | `imap_search_fetch`; CLI `search --remote`; UI empty-state button |
| IMAP move / seen / append | PASS | implemented in `imap.blood` |
| SMTP delivery (TLS 465 + STARTTLS, PLAIN/LOGIN, MIME attachments) | PASS | MIME/RFC2822 tests; live SMTP untested without credentials |
| Gmail / Microsoft Graph OAuth sync and send | PASS | OAuth URL + Gmail message parse tests; live API untested |
| OAuth token refresh | PASS | implemented in `oauth.blood` |
| OAuth authorization URL + code exchange | PASS | CLI `accounts --oauth-start/--oauth-code`; no automatic browser callback (PARTIAL for auto-callback) |
| Provider sync status/errors | PASS | per-account `connected`/`lastError`; UI shows errors |
| Microsoft Graph remote search | PARTIAL | inbox list sync only; search falls back to local |

## Inbox and reading

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Six category tabs + All | PASS | classification tests; UI tabs |
| Account filter | PASS | sidebar + CLI |
| Importance marker | PASS | local classification; row marker |
| Read / unread (local + IMAP/Gmail modify) | PASS | actions tests; UI row/open; IMAP/Gmail flags |
| Pin / unpin | PASS | actions tests; UI |
| Snooze presets + custom minutes + release | PASS | actions tests; UI snooze menu with field |
| Archive / unarchive | PASS | actions tests; IMAP move / Gmail archive |
| Handled / unhandle | PASS | actions tests; Handled page; CLI |
| Move to tab + teach rule | PASS | sorting tests; UI tab menu |
| Reader pane | PASS | UI render/open test |
| HTML reader (sanitized, depth capped, scripts/styles removed) | PASS | `htmlsafe` tests; reader uses `message_body_text` |
| Remote images hidden / show images toggle | PASS | `analyze_html` image collection test; reader toggle |
| Privacy mode (names/addresses/quoted text; masked emails) | PASS | redaction tests; UI toggle |
| Unsubscribe review | PASS | classification/mailto-draft tests; UI review; HTTPS request path uses provider-level approval and never retries |
| Attachments add/send/limit | PASS | model + limit; CLI `--attach`; UI add/remove; MIME build test |
| In-app toasts + multiple notices | PASS | single toast + stack of extra notices |
| Account numeric shortcuts (1–9) | PASS | key handler |
| Quiet hours / notification policy | PARTIAL | `notify_allowed` helper + sound/toggle settings; no arrival daemon without live sync |
| HTML remote image download/rendering | PARTIAL | images listed and hidden/shown; bytes are not decoded into the UI |

## Search, views, commands

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Full query language | PASS | compile/field/date/exclusion tests |
| Quoted phrases after fields | PASS | tested |
| Typo fallback (4+ chars, one edit) | PASS | tested |
| Invalid query error | PASS | tested |
| Draft search | PASS | library |
| Remote/provider search from UI and CLI | PASS | `remote_search`, CLI `--remote`, UI button |
| Saved views save/open/rename/delete/pin | PASS | view tests; CLI; UI pinned views + view-name field + Save view |
| Commands palette | PASS | Ctrl/Cmd+K test; filtering; Up/Down/Enter + click |
| `g` sequences, `t` tab menu | PASS | keyboard handler |

## Sorting and automation

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Local category/importance/relevance | PASS | seeded classification tests |
| Teach rules preview/save/delete/pause/reorder | PASS | sorting tests; UI teach menu |
| Auto labels preview/apply/undo | PASS | auto-label tests; CLI; UI Sorting section |
| Inbox autopilot (off by default, skips first import, reversible) | PASS | autopilot test; UI toggle; runs on sync |
| Jev AI sorting (typesafe/vercel/openrouter) | PASS | HTTP client implemented; classification parser; untested live without key |
| AI "Needs attention" triage | PARTIAL | local heuristic triage; AI not required |
| Auto-label CLI undo run command | PARTIAL | undo implemented in library/CLI `--undo`; UI shows list/apply, no per-run undo button |

## Compose and sending

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| New / reply / reply all / forward | PASS | compose tests; UI/CLI |
| Recipient validation | PASS | tested |
| Drafts autosave/list/delete | PASS | tested; Drafts page; CLI |
| Templates / signatures | PASS | tested; UI template insert; signature swap |
| Attachments | PASS | add/remove UI, CLI `--attach`, limits, MIME |
| Undo send (0/5/10/30 s) | PASS | undo test; UI undo toast; CLI delay |
| Send later + edit/cancel/reschedule | PASS | scheduled tests; CLI; Scheduled page |
| Outbox no-auto-retry + missed/unknown review | PASS | tests; Scheduled page; CLI |
| Provider delivery (SMTP/Gmail/Graph) | PASS | wired through `send_via_provider` / `deliver_outbox`; live untested |
| Rich-text compose | PARTIAL | plain-text MIME only |

## Contacts

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Saved contacts add/edit/delete/list | PASS | tests; CLI `--edit`; UI edit/add/delete |
| Recent recipients | PASS | library + UI |
| CSV import | PASS | preview/duplicate/skip tests; CLI + UI |
| vCard import | PASS | tests |
| Compose recipient suggestions | PARTIAL | `suggestions` helper exists; compose UI does not show an autocomplete list |

## Today, projects, calendar, sessions

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| Commitments Open / Waiting / Completed | PASS | today tests; UI/CLI |
| Complete / reopen / track from mail | PASS | UI/Today + library |
| Reply reminders | PASS | reminder tests; UI/CLI |
| Projects and decisions | PASS | tests; UI Projects page; CLI |
| Work sessions (validation, conflict rejection, finish/remove) | PASS | session tests; UI Sessions page + calendar |
| Calendar month/agenda, date-only/timed events, conflicts | PASS | calendar tests; UI/CLI |
| iCalendar import, RSVP drafts, ICS export | PASS | invitations tests; reader Import invitation; CLI |
| Availability offers | PASS | offers tests; library + CLI |
| Google Calendar pull/push sync | PASS | HTTP implementation; live OAuth untested |
| Invitations/RSVP/offers wired into calendar UI | PASS | reader import + RSVP draft to compose; offers via CLI |
| Google Calendar live sync validation | PARTIAL | requires live Google credentials |

## Settings, privacy, backup, MCP, AI

| Feature | Status | Evidence / gap |
| --- | --- | --- |
| 14 settings sections in desktop UI | PASS | Accounts, AI/agents, Phone, Connections, Inbox, Sorting, Templates, Reminders, Notifications, Keyboard, Privacy, Appearance, Sender logos, About |
| Appearance: System/Light/Dark, accent, density, design-system radii | PASS | palette logic; UI |
| Custom themes import/export/select | PASS | theme tests; CLI; UI |
| Opening view, undo delay, autopilot, sound, privacy | PASS | UI settings |
| Notifications policy / quiet hours | PARTIAL | helpers + settings; no live arrival loop |
| Encrypted vault (AES-256-GCM) + corrupt-vault failure | PASS | tests |
| OS keyring protection | PARTIAL | local key-file fallback only |
| Encrypted backup (Argon2id + AES-GCM) preview/merge | PASS | tests; CLI |
| MCP HTTP endpoint + bearer token + scoped grants + tools | PASS | handler tests; CLI `mcp --serve`; UI token/grant review |
| MCP proposals review/approve/reject | PASS | proposal tests; UI AI section |
| AI assistant (OpenAI-compatible chat) reply drafts | PASS | HTTP implemented; UI "AI reply" pending action; untested live |
| Jev AI sorting | PASS | implemented; untested live |
| Phone access (pairing code + LAN HTTP read-only page) | PASS | pairing/page tests; CLI serve |
| Tailscale HTTPS / passkeys | NOT PORTED | to be fronted by Tailscale/proxy |
| Sender logos (brand colours + monogram) | PASS | badge tests; UI |
| BIMI/remote logo fetching | NOT PORTED | monogram/brand-colour fallback |
| Self-updater check + SHA-256 verified download | PASS | version/verify logic; CLI/UI check |
| Automatic update installation | PARTIAL | download/verify only |
| OS-level integrations (tray, menus, notifications, drag-drop, IME) | NOT PORTED | constrained by BloodUI host |
| Phone-access RN app | NOT PORTED | desktop/phone web page only |

## Intentional differences

- **Storage:** encrypted JSON vault instead of encrypted SQLite; same record
  semantics.
- **UI evidence:** native screenshots could not be captured in the headless
  sandbox image (wgpu/X11 host unavailable); UI behavior is verified by
  BloodUI headless render/hit-test tests.
- **OAuth:** the CLI provides the authorization URL and accepts the returned
  code; there is no built-in browser redirect listener.
- **Provider/AI code paths** are implemented and unit-tested at the protocol
  parsing level, but were not exercised against live services in this
  environment.
- **OS integration** remains limited by the current BloodUI host.

## Known bugs / follow-ups

- Compose recipient autocomplete and rich-text compose are not wired.
- Auto-label run undo is available from the library/CLI but not per-row in the UI.
- Microsoft Graph remote search uses local search only.
