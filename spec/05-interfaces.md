# 05 — Interfaces

## Desktop UI (BloodUI)

Layout mirrors the upstream macOS-style shell:

- **Top bar** (40px): sidebar toggle, centered search input (max 480px),
  Commands button, Compose button.
- **Sidebar** (208px, collapsible): brand lockup; workspace nav (Today,
  Needs attention, Inbox, Sent, Archive, Snoozed, Drafts, Scheduled,
  Handled); pinned saved views; Contacts, Calendar, Settings; accounts with
  `1..9` shortcuts and unread counts; footer sync status.
- **Main pane** (12px radius, inset 8px):
  - Mail page: category tabs (Primary, Social, Promotions, Newsletters,
    Transactions, Updates) + mail list + reader pane (split) or full-width
    reader.
  - List rows: unread dot, importance marker, sender, subject, snippet, time,
    pin badge, attachment icon; compact (38px) or comfortable (54px).
  - Reader: subject, sender/recipients/date, actions (Reply, Reply all,
    Forward, Archive, Pin, Snooze, Unsubscribe, Mark unread), body, attachments.
  - Empty states for empty inbox, no search results, unavailable saved view.
- **Compose** modal: From, To, Cc, Bcc, Subject, template picker, body editor,
  attachment list, Send/Undo/Schedule/Discard. Unsent drafts autosave.
- **Settings** overlay: rail filter + 14 sections grouped into Connections,
  Mail, Assistants, Preferences, System.
- **Commands palette**: Command/Ctrl+K, fuzzy filter, Up/Down, Enter.
- **Toasts**: bottom-right cards; errors and delivery warnings stay until
  dismissed; three or more collapse into an overflow control.
- **Unsubscribe review** dialog: show destination; confirm only on explicit
  action; unsafe destinations blocked.
- **Context menus**: pin, archive, snooze preset, move to tab, mark read,
  handled, unsubscribe.

## Keyboard contract

| Key | Action |
| --- | --- |
| `j` / `k` | Move selection down/up |
| `o` / Enter | Open selected message |
| Escape | Close dialog/reader or go back |
| `i` | Go to Inbox |
| `u` | Toggle read/unread |
| `/` | Focus search |
| `c` | Compose |
| `r` | Reply |
| `a` | Reply all |
| `f` | Forward |
| `e` | Archive |
| `b` | Snooze |
| `s` | Pin/unpin |
| `t` | Move to tab menu |
| `h` | Mark handled |
| `g` then key | Go to Today/Inbox/Sent/Drafts/Settings |
| Cmd/Ctrl+K | Commands palette |
| Up/Down in list | Move selection without opening |

## CLI (`emc2`)

The Blood CLI operates on the same profile vault as the app:

```
emc2 [--profile DIR] <command> [options]
  help | version | status
  accounts
  list [--view inbox|sent|archive|snoozed|handled|all]
       [--account ID] [--tab TAB] [--unread] [--pinned]
       [--limit N] [--offset N] [--json]
  search QUERY [same filters] [--syntax app|plain] [--json]
  read ID [--json]
  thread ID
  archive ID
  unread ID | mark-read ID
  pin ID | unpin ID
  snooze ID <minutes|timestamp> | unsnooze ID
  handled ID | unhandle ID
  move ID <tab>
  compose --to X --subject S --body B [--account ID] [--send] [--delay S]
  outbox [--submit ID | --cancel ID]
  contacts [--add name:email --account ID | --import FILE --preview]
  today [--add title --source ID | --done ID | --reopen ID]
  calendar [--month YYYY-MM] [--add title --date YYYY-MM-DD [--start HH:MM]]
  views [--add name --query Q | --open ID | --delete ID]
  settings [key=value ...]
  export-backup FILE PASSPHRASE | import-backup FILE PASSPHRASE [--preview]
  mcp-serve [--port 32145] [--token T]
```

Exit codes: `0` success, `1` runtime/validation error (message on stderr),
`2` usage error. `--json` prints deterministic JSON; text output is for
humans.

## MCP boundary (parity target)

Endpoint `POST http://127.0.0.1:32145/mcp` with Streamable HTTP JSON-RPC and
`Authorization: Bearer <token>`. Tools: `get_connection_status`,
`list_accounts`, `list_emails`, `search_emails`, `read_email`, `get_thread`,
`mark_read`, `archive_email`, `propose_draft`, `list_proposals`,
`approve_proposal`. MCP is off by default; approvals create local drafts only
and never send.

## Compatibility rules

- The search query language, unsubscribe safety and outbox no-auto-retry rules
  are compatibility-sensitive.
- `read` never marks a message read.
- Pinned, snoozed and handled never change provider flags.
