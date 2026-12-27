# 02 — Feature Matrix

Priority: P0 core parity, P1 important workflow, P2 secondary/hidden.
Status is recorded in `PARITY.md` after implementation.

## Accounts and sync

| Feature | Priority | Inputs | Behaviour | Outputs / errors |
| --- | --- | --- | --- | --- |
| Account list | P0 | account records | Sidebar shows each account with a numbered shortcut and unread count | List or empty state |
| Rename account | P0 | id, name | Blank name restores the address; names show under Privacy while addresses stay masked | Updated sidebar/Settings |
| Remove account | P1 | id | Removes account and its local commitments, projects, decisions and saved rules | Confirmation; removed data |
| Connect account | P1 | provider, address, name | Adds an account (Blood port: local/synthetic provider) | Account appears; validation errors stay in form |
| Sync status | P1 | manual sync | Updates last-sync time, counts and arrival toasts | Error category only; no credentials |
| Provider adapters | P2 | IMAP/OAuth configuration | Upstream connects Gmail/Microsoft OAuth and IMAP/SMTP | Deferred; see PARITY |

## Inbox and reading

| Feature | Priority | Inputs | Behaviour | Outputs / errors |
| --- | --- | --- | --- | --- |
| Category tabs | P0 | messages | Primary, Social, Promotions, Newsletters, Transactions, Updates; manual override; Gmail category otherwise | Filtered list |
| Account filter | P0 | account index | All accounts or one account | Filtered list |
| Importance marker | P0 | relevance | Small marker beside sender for high relevance | Row decoration |
| Read/unread | P0 | click or `u` | Toggles read state; opening marks read unless it is a CLI read | Row style update |
| Pin | P0 | toolbar/context/`s` | Local pin; survives sync; `is:pinned` search | Row badge |
| Snooze | P0 | preset/custom time | Local return time; reappears in original tab when due | Row leaves Inbox until due |
| Archive | P0 | `e` | Removes from Inbox (or moves to Archive), never deletes | Toast with Undo |
| Handled | P1 | button/menu | Hides from Inbox; shows in Handled with who/why; Return to inbox | Toast with Undo |
| Move to tab | P1 | message, tab, teach flag | Changes one message; optional sender rule | Row moves |
| Reader | P0 | selected message | Header (subject, sender, recipients, time), body text, attachments, actions | Reader pane or full-width |
| Privacy | P0 | toggle | Masks names/addresses in list/reader and hides quoted text; images hidden | Masked display |
| Unsubscribe review | P1 | List-Unsubscribe data | Review destination, confirm; https request / mailto draft / manual link; unsafe blocked | Result notice; never auto-retry |

## Search, views and commands

| Feature | Priority | Inputs | Behaviour | Outputs / errors |
| --- | --- | --- | --- | --- |
| Search language | P0 | query | Words, `"phrases"`, `-exclusions`, `from:`, `to:`, `subject:`, `body:`, `account:`, `is:read/unread/pinned`, `has:attachment`, `filename:`, `before:`, `after:` | Matching mail and drafts |
| Typo tolerance | P1 | plain words ≥4 chars | Fallback after exact search; one edit; result notes close spellings | `typos: true` in CLI |
| Saved views | P1 | name, query, filters, sort | Save, open, rename, delete, pin to sidebar; refuses unavailable account | View applied |
| Commands palette | P1 | Command/Ctrl+K, query | Filter app actions; Up/Down and Enter | Runs action |
| Saved drafts search | P1 | query | Drafts included in search with last-saved date | Draft results |

## Sorting and automation

| Feature | Priority | Inputs | Behaviour | Outputs / errors |
| --- | --- | --- | --- | --- |
| Local sorting | P0 | sender, subject, preview | Category + importance + relevance heuristics | Tab and marker |
| Teach rule | P0 | sender, optional condition, category, future-only/apply | Preview matching mail; save; ordered per account; pause; except condition | Rule applied; `Undo` |
| Auto Labels | P1 | account, filter/rule, label or tab | Preview up to 10 recent Inbox; apply to future; label only or route; order; pause; undo run | Labels on matching mail |
| Autopilot | P2 | settings + sorting | Off by default, skips first import, handles low-value unread mail only | Handled entry, reversible |
| AI sorting | P2 | provider key/endpoint | Optional Jev call; failure falls back to local sorting | Deferred/optional |

## Compose and sending

| Feature | Priority | Inputs | Behaviour | Outputs / errors |
| --- | --- | --- | --- | --- |
| Compose | P0 | To/Cc/Bcc, subject, body | New message or reply/reply-all/forward; plain text; autosave draft | Draft saved; validation errors |
| Templates/signatures | P1 | account, template/signature | Insert template (append, fills empty subject); account signature replaced only if unchanged | Draft updated |
| Attachments | P1 | files up to 20, 25 MiB | Metadata shown; send records attachment names | Oversized rejected |
| Undo send | P0 | delay 0/5/10/30 s | Queue snapshot; Undo restores exact draft; expiry submits once | Sent copy or pending |
| Send later | P1 | scheduled time | Scheduled list allows edit/cancel/reschedule; missed/restart held for review | Status transitions |
| Outbox review | P1 | pending records | Restart pending or unknown outcomes require explicit review; never auto-retry | Visible state |
| Replies | P1 | message | Reply quoted body, Reply all keeps participants, Forward restores message | Prefilled draft |

## Contacts, calendar and work

| Feature | Priority | Inputs | Behaviour | Outputs / errors |
| --- | --- | --- | --- | --- |
| Contacts | P1 | add/edit/delete | Account-scoped saved contacts; recipient suggestions | Contacts list |
| Recent recipients | P2 | sent mail | Derived list of people emailed | Contacts page |
| Contact import | P1 | UTF-8 CSV/vCard, account | Preview, confirm, no overwrite of existing addresses, malformed rejected | Imported counts |
| Today / commitments | P1 | open/waiting/completed | Manually confirmed deliverables with evidence links | Today tabs |
| Projects | P2 | conversations, decisions | Group messages; approval before combining accounts | Project list |
| Calendar | P1 | title, date, time, notes, follow-up | Month/agenda views; date-only and timed events; conflict check; follow-ups local | Event saved |
| Work sessions | P2 | task, Busy/Free | Local sessions, conflict rejection | Deferred if time |

## Settings, privacy, backup, MCP

| Feature | Priority | Inputs | Behaviour | Outputs / errors |
| --- | --- | --- | --- | --- |
| Settings | P0 | sections | Accounts, Inbox, Sorting, Templates, Notifications, Keyboard, Privacy, Appearance, About and storage | Persisted preferences |
| Appearance | P0 | mode, design system, accent, density | System/Light/Dark, accents, compact/comfortable | Re-rendered UI |
| Keyboard/mouse | P0 | bindings | Gmail shortcuts: `j/k`, `o/Enter`, `Esc`, `i`, `/`, `c`, `r`, `a`, `e`, `b`, `s`, `u` etc.; double/single click | Selection/actions |
| Encrypted vault | P0 | profile dir | AES-256-GCM encrypted JSON vault; key file 0600; weaker-protection flag | Unlock/save |
| Encrypted backup | P1 | passphrase ≥12 | Export `.emc2-backup`; preview counts; merge without delete | Backup/restore |
| MCP endpoint | P2 | token, tools | Off by default; read cached mail, search, propose drafts; approvals save drafts only | Deferred/partial |
| Notifications/toasts | P1 | arrivals, outcomes | Bottom-right cards; errors require dismissal; overflow stack | Toasts |
