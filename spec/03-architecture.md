# 03 — Architecture

## Upstream shape (reference)

- `server-rs/` — Axum mail service: encrypted SQLite records (`store.rs`),
  IMAP/SMTP providers, search (`search.rs`), sorting (`sorting.rs`), mail
  actions, drafts, outbox, contacts, calendar, workspace, MCP, backups.
- `desktop/gpui-prototype/` — GPUI shell, sidebar, mail list, reader, compose,
  settings (14 sections), theme/motion, notifications.
- State is a `Snapshot` of messages, accounts, rules, preferences, triage,
  reminders, labels and arrivals served to the desktop UI.

## Blood port shape

```
workspace.blood
packages/
  emc2/            # library: model, sorting, search, store, actions, compose,
                   # contacts, calendar, today, backup, mcp helpers
  emc2-cli/        # `emc2` command-line client over the local profile vault
  emc2-app/        # BloodUI native desktop app
spec/
```

### `emc2` library modules

| File | Responsibility | Upstream analogue |
| --- | --- | --- |
| `model.blood` | Accounts, messages, drafts, rules, views, contacts, events, commitments, settings, outbox | store JSON records |
| `store.blood` | Encrypted vault load/save, migrations, profile paths, atomic writes | `store.rs` + encryption layer |
| `sorting.blood` | Local category/importance/relevance, teach rules, auto labels, autopilot | `sorting.rs`, `auto_labels.rs` |
| `search.blood` | Query parser, matcher, typo tolerance, draft search | `search.rs` |
| `actions.blood` | Read/pin/snooze/archive/handled/category + undo snapshots | `mail_actions.rs` |
| `compose.blood` | Draft builders, recipients, signatures/templates, attachments | `drafts.rs`, `compose_markup.rs` |
| `outbox.blood` | Undo send, scheduled send, outbox states and review | `outbox.rs` |
| `contacts.blood` | Saved contacts, recents, CSV/vCard parsing and merge | `contacts.rs` |
| `calendar.blood` | Local events, month/agenda grids, conflict checks | `calendar.rs` |
| `workspace.blood` | Today commitments, projects, decisions | `workspace.rs` |
| `backup.blood` | Passphrase-encrypted workspace backup export/preview/merge | `workspace_backup.rs` |
| `seed.blood` | Deterministic synthetic mailbox fixture | test fixtures |

### `emc2-app` BloodUI modules

| File | Responsibility |
| --- | --- |
| `main.blood` | Native window loop (`bloodui.NativeWindow`), event dispatch, redraw |
| `state.blood` | UI selection, active page/tab, dialogs, command palette, toasts |
| `views_*.blood` | Sidebar/header, mail list, reader, compose, settings, contacts, calendar, Today |

The Blood app owns one `Workspace` entity; the store writes after every mutation.
All UI is built from `bloodui` elements/kit components; no web view, HTML or
browser runtime is used.

## Data flow

1. Startup resolves the profile directory (or `--profile`), loads and decrypts
   the vault, and seeds deterministic sample data if the vault is absent.
2. `emc2.search` compiles a query; the list view filters by active page, tab,
   account, search and sort.
3. A UI action produces a message; `app.on` (or BloodUI event handlers) call
   `emc2.actions` / `emc2.compose` and persist the vault.
4. Background timers (in the UI loop and CLI) release snoozes, submit due
   outbox mail and raise toasts.

## Dependencies

- Blood 0.0.24 stdlib (`std.json`, `std.crypto`, `std.time`, `std.sys`).
- BloodUI (`bloodui`) pinned by commit; uses Blood `ui` native window host.
- Upstream license/attribution preserved in `LICENSE`.
