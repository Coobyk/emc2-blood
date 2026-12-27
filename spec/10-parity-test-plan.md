# 10 — Parity Test Plan

Fixtures: deterministic synthetic accounts and messages from
`emc2.seed` (same data every run; see `assets/fixtures/seed.json`).

## Data and core

| Check | Fixture | Expected |
| --- | --- | --- |
| Vault round trip | seeded workspace | save → load equals original; wrong key fails |
| Account CRUD | 2 accounts | rename, remove, unread counts |
| Category classification | seeded senders | each Gmail category heuristic and importance |
| Teach rule preview/save | sender rule | preview count; apply future-only vs existing; paused rule ignored; except condition |
| Auto label preview/apply/undo | filter rule | at most 10 previews; labels apply; undo removes run |
| Autopilot | first import vs later mail | skips first import; only low-value unread; reversible |
| Mail actions | message | read, pin, snooze, unsnooze, archive, unarchive, handled, unhandle, move; undo restores snapshot |
| Search fields | crafted messages | every field, exclusion, phrase, date boundary, typo fallback |
| Invalid queries | bad inputs | invalid search error |
| Drafts | compose | autosave, list, delete, reply/reply-all/forward body |
| Templates/signatures | account + template | append text; subject only if empty; signature swap only if unchanged |
| Undo send | delayed send | pending → undo restores draft; expiry submits once |
| Send later | scheduled send | edit/cancel/reschedule; missed on restart; no auto resend |
| Contacts import | CSV and vCard | preview counts, no overwrites, malformed skip |
| Calendar | events | date-only and timed; month/agenda; conflict; follow-up |
| Today | commitments | open/waiting/completed; complete/reopen; evidence |
| Saved views | query + filters | save/open/rename/delete/pin; missing account refuses |
| Unsubscribe | https/mailto/http/unsafe | review required; unsafe blocked; mailto draft |
| Backup | passphrase | export → preview → merge; wrong passphrase fails |
| CLI JSON | seeded vault | deterministic fields and exit codes |
| UI render & events | headless `TestAppContext` | open inbox, search, select, read, compose, settings, contacts, calendar |

## Acceptance criteria

- Every P0 feature in `02-features.md` has a passing test or a documented gap
  in `PARITY.md`.
- No legacy Rust/Node/Electron source or manifests remain in the repository
  (checked with `scripts/scan_legacy_sources.py`).
- `blood check`, `blood test`, `blood lint` pass in the Heaven sandbox.
- The README states exactly what is implemented and what is not.

## Verification commands

```sh
hvn sandbox exec emc2-blood -- sh -c 'cd /work/emc2 && blood pkg fetch && blood check && blood test && blood lint'
hvn sandbox exec emc2-blood -- sh -c 'cd /work/emc2 && blood build emc2cli.main -o dist/emc2-cli && ./dist/emc2-cli --profile /tmp/p status'
```
